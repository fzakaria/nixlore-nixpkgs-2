From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Enabling_GNOME=E2=80=99s_experimental_realtime-scheduling_u?= =?utf-8?q?nsets_LD=5FLIBRARY=5FPATH?=
Date: Sat, 29 Aug 2020 15:20:07 +0000
Message-ID: <90201.c683304279@nixpkgs.nixlore.dev>
In-Reply-To: <90201@nixpkgs.nixlore.dev>
References: <90201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90201#issuecomment-683304279
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome shell, or rather mutter gained the ability to run with soft realtime scheduling, which in theory should improve performance. To get this to work we need a security wrapper which provides the necessary capability.

It's worth noting that it's not enough to launch with the capability, there's a gsettings switch which needs to be turned on too  (mutter's `experimental-features` array needs to contain `'rt-scheduler'`).
    
> So, we don't open a PR because we don't know to explain what's wrong with the wrapper right?

I've kinda forgot about the issue, but we should probably disable the wrapper for now since it breaks things (would be nice to get into 20.09). Regardless of our understanding the underlying issue, it's a fairly minor feature which probably aren't used by many people (especially since it's not enabled by default).

Might be nice having a preference for it, but it's not a big deal tbh.

> Could it be that e.g LD_LIBRARY_PATH are not inherited by this executable?

Yeah, that sounds likely. If the patch you posted works that rules out the systemd service as the culprit, which pretty much leaves the security wrapper.

Edit: yeah, `LD_LIBRARY_PATH` is cleared when an application with extra capabilities: https://stackoverflow.com/questions/9843178/linux-capabilities-setcap-seems-to-disable-ld-library-path. Not sure if the same goes for `TZDIR` though, that doesn't really make sense.
