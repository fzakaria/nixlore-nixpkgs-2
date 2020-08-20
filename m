From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: Enable --install, bugfixes
Date: Thu, 20 Aug 2020 01:51:37 +0000
Message-ID: <95776.rc473525674@nixpkgs.nixlore.dev>
In-Reply-To: <95776.rc473503890@nixpkgs.nixlore.dev>
References: <95776@nixpkgs.nixlore.dev> <95776.rc473503890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95776#discussion_r473525674
X-GitHub-Login: wchresta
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

I wanted to have `includedLibs` separate as I expect to create packages from them later. But you're absolutely correct, neither the idris2version construct not the includedLibs are strictly necessary. These are precursors to potential build arguments. I'll clean it up, thanks :)
