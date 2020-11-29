From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add host platform to rlib hash suffix
Date: Sun, 29 Nov 2020 01:35:58 +0000
Message-ID: <105305.rc532128554@nixpkgs.nixlore.dev>
In-Reply-To: <105305.patch.8c479059b9a1@nixpkgs.nixlore.dev>
References: <105305@nixpkgs.nixlore.dev> <105305.patch.8c479059b9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105305#discussion_r532128554
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -250,7 +250,7 @@ stdenv.mkDerivation (rec {
>        depsMetadata = lib.foldl' (str: dep: str + dep.metadata) "" (dependencies ++ buildDependencies);
>        hashedMetadata = builtins.hashString "sha256"
>          (crateName + "-" + crateVersion + "___" + toString (mkRustcFeatureArgs crateFeatures) +
> -          "___" + depsMetadata);
> +          "___" + depsMetadata + "___" + stdenv.hostPlatform.config);

Can we do something with `toRustTarget` instead? There are some cases where that target is different than `hostPlatform.config` and I think it would be good to follow it in those cases.
