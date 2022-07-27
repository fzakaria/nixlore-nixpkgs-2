From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 27 Jul 2022 23:38:51 +0000
Message-ID: <183099.rc931663289@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.7a7f1ae4540e@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.7a7f1ae4540e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r931663289
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  native = rustPlatform.buildRustPackage {
> +    name = name + "-native";
> +
> +    inherit src;
> +
> +    sourceRoot = name + "/rust";
> +    cargoLock.lockFile = ./Cargo.lock;
> +

This needs `darwin.apple_sdk.frameworks.Security` added to `buildInputs` here on darwin.
