From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idris2: fix build on MacOS
Date: Sat, 06 Jun 2020 19:42:22 +0000
Message-ID: <89548.rc436295382@nixpkgs.nixlore.dev>
In-Reply-To: <89548.patch.189b0473c638@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev> <89548.patch.189b0473c638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548#discussion_r436295382
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>      patchShebangs --build tests
>    '';
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [ "PREFIX=$(out) OS=" ];

This will probably break builds on cygwin. Since there's a chance it might build there, I would prefer leaving the OS setting alone or at least only overwrite it when darwin.
