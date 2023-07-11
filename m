From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Tue, 11 Jul 2023 21:12:10 +0000
Message-ID: <236370.rc1260287700@nixpkgs.nixlore.dev>
In-Reply-To: <236370.rc1231049265@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev> <236370.rc1231049265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#discussion_r1260287700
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

Could you elaborate a bit on the concern? Is it that it may cause unforseen breakage upon merge? Confuse future users? Something else?

Tbh, I would be for a tree-wide (plus doc) change from `sourceRoot = "source/…"` → `sourceRoot = "${src.name}/…"` because, tbh, I was flummoxed for a while upon initially using `applyPatches` why the sourceRoot wasn’t working anymore. If it had always been used `${src.name}` instead of `source` it would have just worked. Alternatively could change the name in `applyPatches`… I don’t really have a strong opinion either way.
