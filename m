From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Thu, 01 Jun 2023 11:34:56 +0000
Message-ID: <234070.rc1213016356@nixpkgs.nixlore.dev>
In-Reply-To: <234070.patch.29124b85cf8c@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.patch.29124b85cf8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1213016356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -182,6 +182,20 @@ in lib.makeExtensible (self: {
> [...]
>  
> +  # The minimum Nix version supported by Nixpkgs
> +  minimum =
> +    let
> +      minver = import ../../../../lib/minver.nix;
> +      major = lib.versions.major minver;
> +      minor = lib.versions.minor minver;
> +      attribute = "nix_${major}_${minor}";

```suggestion
      attribute = "nix_${lib.versions.major minver}_${lib.versions.minor minver}";
```
nit
