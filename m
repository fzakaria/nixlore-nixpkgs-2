From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Sat, 20 Feb 2021 09:35:53 +0000
Message-ID: <113390.rc579630943@nixpkgs.nixlore.dev>
In-Reply-To: <113390.rc577573183@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev> <113390.rc577573183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#discussion_r579630943
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
> @@ -22,11 +22,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [texinfo];
>  
> -  patchPhase = ''
> -    echo '"${version}.nixos"' > version.lisp-expr

I see what you mean.
I was about to revert that part, but it didn't seem to cause a problem with the build, so I checked how it's used.
In (doc/GIT-WORKFLOW.MD)[https://github.com/sbcl/sbcl/blob/master/doc/GIT-WORKFLOW.md] it says that this ceased to be useful after switching from CVS to a decentralised, branching VCS.
Thus, "in Git workflow, version.lisp-expr no longer exists in the repository, nor is the version number prepended to commit messages." 
There's more explanation in that file, but the upshot is that its use is deprecated if you're building from `git`.
`doc/GIT-WORKFLOW.md` is about 10 years old, and `sbc/default.nix` dates back 11 years to 2009, so I think this is a historical artifact that's survived until now simply because it didn't break anything.
