From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 13:49:46 +0000
Message-ID: <156347.rc790760806@nixpkgs.nixlore.dev>
In-Reply-To: <156347.patch.d6521c5ef7ef@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev> <156347.patch.d6521c5ef7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#discussion_r790760806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15103,7 +15103,7 @@ with pkgs;
>  
>    mkcert = callPackage ../development/tools/misc/mkcert { };
>  
> -  mkdocs = callPackage ../development/tools/documentation/mkdocs { };
> +  mkdocs = with python3Packages; toPythonApplication mkdocs;

Should've used `git mv` for the derivation. Now `git rm` should pick up the move.
