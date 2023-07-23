From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Sun, 23 Jul 2023 20:59:53 +0000
Message-ID: <236370.rc1271557269@nixpkgs.nixlore.dev>
In-Reply-To: <236370.rc1231049265@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev> <236370.rc1231049265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#discussion_r1271557269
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

> Is it that it may cause unforseen breakage upon merge? Confuse future users?

yes and yes

---

I don't, please ask in nixos-dev on matrix
