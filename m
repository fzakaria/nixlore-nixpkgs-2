From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernels: set testing to latest if it's newer
Date: Mon, 08 Nov 2021 14:50:00 +0000
Message-ID: <144979.rc744797302@nixpkgs.nixlore.dev>
In-Reply-To: <144979.patch.8766e6b02879@nixpkgs.nixlore.dev>
References: <144979@nixpkgs.nixlore.dev> <144979.patch.8766e6b02879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144979#discussion_r744797302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -97,13 +97,14 @@ let
> [...]
> +      passthru = rec {
>          inherit version modDirVersion config kernelPatches configfile
>            moduleBuildDependencies stdenv;
>          inherit isZen isHardened isLibre;
>          isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
> -        kernelOlder = lib.versionOlder version;
> -        kernelAtLeast = lib.versionAtLeast version;
> +        baseVersion = (lib.head (lib.splitString "-rc" version));

```suggestion
        baseVersion = lib.head (lib.splitString "-rc" version);
```
