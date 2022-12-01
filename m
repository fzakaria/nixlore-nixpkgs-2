From: "calavera" <calavera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: avoid impurity
Date: Thu, 01 Dec 2022 01:07:33 +0000
Message-ID: <203841.rc1036596014@nixpkgs.nixlore.dev>
In-Reply-To: <203841.patch.64d0d965d3ee@nixpkgs.nixlore.dev>
References: <203841@nixpkgs.nixlore.dev> <203841.patch.64d0d965d3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203841#discussion_r1036596014
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -13,20 +21,25 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  checkFlags = [
> -    # Disabled because it accesses the network.
> -    "--skip test_download_example"
> -    # Disabled because it makes assumptions about the file system.
> -    "--skip test_target_dir_from_env"
> -  ];
> +  CARGO_LAMBDA_BUILD_INFO = "(1970-01-01Z)";

Build information helps me understand how people install/build cargo-lambda. Can you replace the date with the following?

```suggestion
  CARGO_LAMBDA_BUILD_INFO = "(nixpkg)";
```
