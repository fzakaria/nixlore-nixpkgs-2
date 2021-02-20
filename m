From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Sat, 20 Feb 2021 11:05:23 +0000
Message-ID: <113390.rc579641239@nixpkgs.nixlore.dev>
In-Reply-To: <113390.rc577573183@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev> <113390.rc577573183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#discussion_r579641239
X-GitHub-Login: sternenseemann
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

This is what it is set to in the relase tarball:

```
tar -xjOf /nix/store/k6gxslva6zvdgl0wbmgpgnh4qv55h3p3-sbcl-2.0.8-source.tar.bz2 sbcl-2.0.8/version.lisp-expr
;;; This file is auto-generated using generate-version.sh. Every time
;;; you re-run make.sh, this file will be overwritten if you are
;;; working from a Git checkout.
"2.0.8"
```

So it still holds that we overwrite this to say `2.0.8.nixos` which means we change something about the build process, rather than just removing unused code.
