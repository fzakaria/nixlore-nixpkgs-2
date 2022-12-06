From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/manual: document kernel backporting policy and implications of it
Date: Tue, 06 Dec 2022 15:43:46 +0000
Message-ID: <204780.rc1041140275@nixpkgs.nixlore.dev>
In-Reply-To: <204780.patch.8476b02749ac@nixpkgs.nixlore.dev>
References: <204780@nixpkgs.nixlore.dev> <204780.patch.8476b02749ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204780#discussion_r1041140275
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -138,3 +148,23 @@ $ cd linux-*
> [...]
> +
> +It's a common issue that the latest stable version of ZFS doesn't support the latest
> +available Linux kernel. It's possible to pin the system to the latest available kernel
> +version *that is supported by ZFS* like this:
> +
> +```nix
> +{
> +  boot.kernelPackages = pkgs.zfs.latestCompatibleLinuxPackages;

Thinking about this a bit more...

Given that the manual makes no mention of ZFS, and given the issues that using `latestCompatibleLinuxPackages`, should this really be the first option that we give to users? Imagine a novice user that googles "nixos zfs docs" and this is the first result that pops up (and the only one under `https://nixos.org/manual/nixos/`). Many people would copy this code snippet and not bother reading the warnings that follow. Could we instead suggest something safer, along the lines of:

```suggestion
  
  # Use the current longterm kernel, if ZFS supports it,
  # otherwise use an older one that is the latest supported by ZFS.
  boot.kernelPackages = let
    defaultKernel = pkgs.linuxPackages.kernel
    zfsLatestKernel = pkgs.zfs.latestCompatibleLinuxPackages.kernel
  in
    if zfsLatestKernel.kernelAtLeast defaultKernel.version
    then defaultKernel
    else zfsLatestKernel;
```
