From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Wed, 17 Feb 2021 12:32:07 +0000
Message-ID: <113390.rc577573183@nixpkgs.nixlore.dev>
In-Reply-To: <113390.patch.2b20453a39d3@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev> <113390.patch.2b20453a39d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#discussion_r577573183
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

Maybe the `.nixos` suffix for the version was intentional? The [sbcl build system uses this file](https://github.com/sbcl/sbcl/blob/545d04f6ac15cdf678f97015c11efd9f92d8afee/generate-version.sh#L14-L26).
