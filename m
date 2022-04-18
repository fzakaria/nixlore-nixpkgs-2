From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 18 Apr 2022 16:08:00 +0000
Message-ID: <169201.c1101528606@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1101528606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that does not reveal much so perhaps the bubblewrap issue is indeed the cause.

I would expect the bwrap error to come from

https://github.com/WebKit/WebKit/blob/0eaa48964a00d47f5b1dd9d5fd8b589d5ac74b13/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp#L326

but it should `--bind-try`. Though the error sounds like it might be failing inside the sandbox

https://github.com/containers/bubblewrap/blob/77d1a77ea20eb2e3fb3ca84a2bbe241d0d454071/bubblewrap.c#L1180

I would guess the issue might be that `/run` exists in the sandbox and is not a [directory](https://github.com/containers/bubblewrap/blob/43c2d32d7f03ce502c248ff6575c1ce5e205ecd5/utils.c#L656).

But I still cannot reproduce that, even though I have `/run/current-system/sw/share` in `XDG_DATA_DIRS`.

Could you also check `strace --output=strace.log --decode-fds=all --follow-forks --string-limit=1000 -e execve -e memfd_create -e write $(dirname $(dirname $(readlink -f $(type -p gnome-control-center))))/libexec/gnome-control-center-goa-helper create-account google wayland:0` (specifically looking for writes to `memfd:bwrap`).

----

Also, as a workaround, you might try running `env XDG_DATA_DIRS= $(dirname $(dirname $(readlink -f $(type -p gnome-control-center))))/libexec/gnome-control-center-goa-helper create-account google wayland:0` to skip the font directory from being mounted.
