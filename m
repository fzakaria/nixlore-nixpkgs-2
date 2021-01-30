From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sat, 30 Jan 2021 20:53:24 +0000
Message-ID: <109094.rc567313218@nixpkgs.nixlore.dev>
In-Reply-To: <109094.patch.96818a4e0541@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.patch.96818a4e0541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r567313218
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/copy-modules-closure/default.nix b/pkgs/build-support/kernel/copy-modules-closure/default.nix
> @@ -0,0 +1,14 @@
> +{ lib, rustPlatform, nukeReferences, kmod }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "copy-modules-closure";
> +  version = "0.1.0";
> +  src = ./.;
> +  cargoSha256 = "sha256-EJED45EoPp2Oq7cIenM6UPicr5KxHYVOZVfVM9PwCiQ=";

You could actually set `cargoVendorDir` to not having to maintain a checksum here:

```
cargoVendorDir = "vendor";
```
