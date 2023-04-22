From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simpler, saner cross-compilation
Date: Sat, 22 Apr 2023 04:12:47 +0000
Message-ID: <227327.c1518502181@nixpkgs.nixlore.dev>
In-Reply-To: <227327@nixpkgs.nixlore.dev>
References: <227327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227327#issuecomment-1518502181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin thanks for pointing out `activatePackage()`.

https://github.com/NixOS/nixpkgs/blob/e6899c3b249d57f5c702e4a31e3bd088ff369da2/pkgs/stdenv/generic/setup.sh#L647-L650

https://github.com/NixOS/nixpkgs/blob/e6899c3b249d57f5c702e4a31e3bd088ff369da2/pkgs/stdenv/generic/setup.sh#L683-L698

Ugh.  I sort of wish hooks didn't exist, at least as bash scripts...  I wish they were managed at the level of Nix code and stitched together by `mkDerivation`.  But getting to that point is an even bigger job than eliminating splicing, so I should stop hoping.

My initial instinct is that we could stash these offsets in a `__offset` attribute of the packages.  So for a `build==host` situation `pkgsOnBuild.bash != pkgsOnHost.bash` but only because of this attribute -- `(pkgsOnBuild.bash // {__offset=null;}) == (pkgsOnHost.bash // {__offset=null;})`.  And the attribute should probably warn people that it exists only to implement setup hooks and shouldn't be used for anything else since it could go away in some far-future world where we assemble and sort the hook list in nix instead of in bash.


> initial work #227502

Awesome, will review.
