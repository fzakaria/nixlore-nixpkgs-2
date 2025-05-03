From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus: does not build reproducibly
Date: Sat, 03 May 2025 16:11:33 +0000
Message-ID: <230290.c2848691585@nixpkgs.nixlore.dev>
In-Reply-To: <230290@nixpkgs.nixlore.dev>
References: <230290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230290#issuecomment-2848691585
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, 'just' disabling parallelism (as [openSUSE does](https://build.opensuse.org/projects/openSUSE:Slowroll:Base:2/packages/ibus/files/ibus.spec?expand=1)) makes the ibus build noticably slower (like, 5x).

The upstream issue suggests the issue may be related to nondeterminism in whether the build uses the valac-generated source files from the release tarball or not. Perhaps an improvement would be to always rebuild these ourselves (perhaps even using the git source as source instead of the release tarball).

Even then, valac might not be deterministic (e.g. https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=802528)
