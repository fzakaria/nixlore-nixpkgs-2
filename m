From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Mon, 05 Dec 2022 23:57:36 +0000
Message-ID: <194475.rc1040238899@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1040191716@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1040191716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1040238899
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -15,61 +15,50 @@
> [...]
> -, buildAndTestSubdir ? null
> -, ... } @ args:
> -
> -assert cargoVendorDir == null && cargoLock == null
> -    -> !(args ? cargoSha256 && args.cargoSha256 != null) && !(args ? cargoHash && args.cargoHash != null)
> -    -> throw "cargoSha256, cargoHash, cargoVendorDir, or cargoLock must be set";
> -assert buildType == "release" || buildType == "debug";
> +let rustOverlay =

According to the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-definition):

> Overlays are Nix functions which accept two arguments, conventionally called self and super, and return a set of packages.

`rustOverlay` doesn't fulfill the "set of packages" criterion, so using sth more vague seems sensible, will change :+1:
