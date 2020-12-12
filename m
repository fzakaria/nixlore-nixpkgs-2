From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to start with "Couldn't find matching GLX visual"
Date: Sat, 12 Dec 2020 18:13:51 +0000
Message-ID: <106503.c743794610@nixpkgs.nixlore.dev>
In-Reply-To: <106503@nixpkgs.nixlore.dev>
References: <106503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106503#issuecomment-743794610
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some snooping around.

Putting `echo $LD_LIBRARY_PATH > /tmp/foo; echo %command%` in Launch Options for a game results in a `/tmp/foo` containing:

    /lib32:/lib64:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib

Running `echo $LD_LIBRARY_PATH` in `steam-run sh` results in:

    /lib32:/lib64:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib${LD_LIBRARY_PATH:+:}/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32

It seems Nix's FHS wrapper is already putting the OpenGL drivers in the `$LD_LIBRARY_PATH` for us, but it looks like a possible escaping issue which Steam is now not handling well? It cuts off the path right at the `$` which is before the drivers appear in the path.
