From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 16 Jun 2022 23:24:07 +0000
Message-ID: <177538.rc899637777@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r899637777
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
> @@ -37,22 +36,21 @@ stdenv.mkDerivation rec {
> [...]
> -    vala
>    ] ++ lib.optionals stdenv.isDarwin [
>      fixDarwinDylibNames
>    ];
>    installCheckInputs = [
>      # running libical-glib tests
> -    (python3.withPackages (pkgs: with pkgs; [
> +    (buildPackages.python3.withPackages (pkgs: with pkgs; [

same as tracker
