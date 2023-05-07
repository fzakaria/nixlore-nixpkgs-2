From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: impure glibc error when building formats
Date: Sun, 07 May 2023 22:00:53 +0000
Message-ID: <230519.c1537549860@nixpkgs.nixlore.dev>
In-Reply-To: <230519@nixpkgs.nixlore.dev>
References: <230519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230519#issuecomment-1537549860
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meanwhile, I discovered my nix install (via the Debian package) couldn't sandbox properly. After removing the Debian package and installing nixpkgs proper, I could sandbox the build and avoid the issue. So this is in part a bug of the Debian nix package (because it does not sandbox properly).

My suspicions are also on the `system` function in perl, which calls `/bin/sh` (hardcoded!). That's my current best guess as to why the impure linker is involved. Maybe the correct solution to compile perl with the correct `/bin/sh`, if that's even possible... ?

In the meanwhile, if non-sandboxed builds must be supported, we should definitely revert before 23.05 branches off.
