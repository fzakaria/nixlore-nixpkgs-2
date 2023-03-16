From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: support extra registries
Date: Thu, 16 Mar 2023 00:17:53 +0000
Message-ID: <221381.rc1137912520@nixpkgs.nixlore.dev>
In-Reply-To: <221381.patch.48dc4386a44c@nixpkgs.nixlore.dev>
References: <221381@nixpkgs.nixlore.dev> <221381.patch.48dc4386a44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221381#discussion_r1137912520
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -89,18 +93,22 @@ let
> [...]
>      let
>        gitParts = parseGit pkg.source;
>      in
> -      if pkg.source == "registry+https://github.com/rust-lang/crates.io-index" then
> +      if builtins.hasAttr pkg.source registries then
>        let
> -        crateTarball = fetchCrate pkg;
> +        crateTarball = fetchCrate (builtins.getAttr pkg.source registries) pkg;

this is more readable to me

```suggestion
        crateTarball = fetchCrate registries.${pkg.source} pkg;
```
