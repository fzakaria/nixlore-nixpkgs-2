From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gauge: fix darwin build
Date: Sat, 20 May 2023 12:34:03 +0000
Message-ID: <232950.rc1199606441@nixpkgs.nixlore.dev>
In-Reply-To: <232950@nixpkgs.nixlore.dev>
References: <232950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232950#discussion_r1199606441
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -288,6 +288,13 @@ self: super: ({
>      '' + drv.postPatch or "";
>    }) super.foldl;
>  
> +  # Merged upstream, but never released. Allows both intel and aarch64 darwin to build.
> +  # https://github.com/vincenthz/hs-gauge/pull/106
> +  gauge = appendPatch (pkgs.fetchpatch {
> +    url = "https://github.com/vincenthz/hs-gauge/commit/3d7776f41187c70c4f0b4517e6a7dde10dc02309.patch";

```suggestion
    name = "darwin-aarch64-fix.patch";
    url = "https://github.com/vincenthz/hs-gauge/commit/3d7776f41187c70c4f0b4517e6a7dde10dc02309.patch";
```
