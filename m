From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Sat, 04 Feb 2023 23:37:46 +0000
Message-ID: <212712.rc1096599622@nixpkgs.nixlore.dev>
In-Reply-To: <212712.rc1096596409@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.rc1096596409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1096599622
X-GitHub-Login: amarshall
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

Only the GUI desktop client uses it as far as I can tell (searching for `desktop_native` in `./apps` only yields results in `apps/desktop`).
