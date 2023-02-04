From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Sat, 04 Feb 2023 22:57:21 +0000
Message-ID: <212712.rc1096596409@nixpkgs.nixlore.dev>
In-Reply-To: <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1096596409
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,126 @@
> [...]
> -  desktopItem = makeDesktopItem {
> -    name = "bitwarden";
> -    exec = "bitwarden %U";
> -    icon = "bitwarden";
> -    comment = "A secure and free password manager for all of your devices";
> -    desktopName = "Bitwarden";
> -    categories = [ "Utility" ];
> +  desktop-native = rustPlatform.buildRustPackage rec {

Does someone know whether the CLI will also use the Rust code at some point? In that case it might make sense to put this in its own file.
