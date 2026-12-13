From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshadinglanguage: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:36:02 +0000
Message-ID: <597419.rc4903575145@nixpkgs.nixlore.dev>
In-Reply-To: <597419.patch.68b2c0b26ecc@nixpkgs.nixlore.dev>
References: <597419@nixpkgs.nixlore.dev> <597419.patch.68b2c0b26ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597419#discussion_r4903575145
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
> @@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Override defaults.
>      (lib.cmakeFeature "LLVM_BC_GENERATOR" "${clang}/bin/clang++")
>      (lib.cmakeFeature "LLVM_DIRECTORY" "${llvm}")
> +    (lib.cmakeFeature "LLVM_CONFIG" "${lib.getDev llvm}/bin/llvm-config")

`lib.getExe' (lib.getDev llvm) "llvm-config"` also works
