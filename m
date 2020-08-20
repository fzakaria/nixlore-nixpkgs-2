From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: Enable --install, bugfixes
Date: Thu, 20 Aug 2020 01:18:06 +0000
Message-ID: <95776.rc473503890@nixpkgs.nixlore.dev>
In-Reply-To: <95776.patch.24d5c73aa81b@nixpkgs.nixlore.dev>
References: <95776@nixpkgs.nixlore.dev> <95776.patch.24d5c73aa81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95776#discussion_r473503890
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -3,9 +3,14 @@
> [...]
>  # Uses scheme to bootstrap the build of idris2
> -stdenv.mkDerivation rec {
> -  name = "idris2";
> -  version = "0.2.1";
> +let
> +  idris2name = "idris2";
> +  idris2version = "0.2.1";
> +  includedLibs = [ "base" "contrib" "network" "prelude" ];

Purely cosmetic, but can't this be just `pname = "idris2"; version = "0.2.1"; name = "${pname}-${version}" rather than defining `idris2name`, etc.?
