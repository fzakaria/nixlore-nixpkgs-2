From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: mangohud stopped working with soldier runtime beta
Date: Fri, 17 Feb 2023 14:42:26 +0000
Message-ID: <213366.c1434742746@nixpkgs.nixlore.dev>
In-Reply-To: <213366@nixpkgs.nixlore.dev>
References: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366#issuecomment-1434742746
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your Mesa is linked to `libelf.so.0` then you should keep it, if your Mesa is linked to `libelf.so.1` then you probably don't need `libelf.so.0`.

These two libraries are approximately compatible at the API level (they're both based on a third-party API originating in Solaris, if I understand correctly) and in simpler cases like the way GLib uses libelf, swapping between them is as simple as a recompile (for example Debian's GLib switched from `libelf.so.0` to `libelf.so.1` in 2014).

From the pressure-vessel/soldier/Steam point of view, the `libelf.so.1` from elfutils is the one we're interested in.
