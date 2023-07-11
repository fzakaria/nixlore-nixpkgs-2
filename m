From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Tue, 11 Jul 2023 13:29:03 +0000
Message-ID: <236370.rc1259740890@nixpkgs.nixlore.dev>
In-Reply-To: <236370.rc1231049265@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev> <236370.rc1231049265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#discussion_r1259740890
X-GitHub-Login: SuperSandro2000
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

I think the main problem I have with this PR is the unintended name change when no patches are supplied
