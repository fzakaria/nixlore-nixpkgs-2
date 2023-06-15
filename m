From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Thu, 15 Jun 2023 14:35:41 +0000
Message-ID: <236370.rc1231115499@nixpkgs.nixlore.dev>
In-Reply-To: <236370.rc1231049265@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev> <236370.rc1231049265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#discussion_r1231115499
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -48,7 +48,7 @@ let
>    desktop-native = rustPlatform.buildRustPackage {
>      pname = "bitwarden-desktop-native";
>      inherit src version;
> -    sourceRoot = "source-patched/apps/desktop/desktop_native";
> +    sourceRoot = "${src.name}/apps/desktop/desktop_native";

I actually think this is better because it doesn’t couple to the implementation of `name` in `src`. FWIW there are already 80+ instances matching the regex `sourceRoot = .*src\.name` in Nix files in nixpkgs, and this was the *only* instance of `source-patched` in all of nixpkgs.
