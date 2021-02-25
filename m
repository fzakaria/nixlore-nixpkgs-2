From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Thu, 25 Feb 2021 10:00:38 +0000
Message-ID: <113390.rc582699287@nixpkgs.nixlore.dev>
In-Reply-To: <113390.rc577573183@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev> <113390.rc577573183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#discussion_r582699287
X-GitHub-Login: 7c6f434c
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

I think we change some low-level system stuff (like uname call) so it makes sense to have a suffix, and we do not pass git to SBCL build, so it is not clear we should drop the version (and start-up banner does end up displaying this version, so it is not completely moot)
