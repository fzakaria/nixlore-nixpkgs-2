From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Wed, 18 Aug 2021 10:56:01 +0000
Message-ID: <132583.rc691127628@nixpkgs.nixlore.dev>
In-Reply-To: <132583.patch.9e42d02047fe@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev> <132583.patch.9e42d02047fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#discussion_r691127628
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -710,6 +710,7 @@ rec {
>  
>    mkOptionDefault = mkOverride 1500; # priority of option defaults
>    mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
> +  mkImageMediaOverride = mkOverride 60; # image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce

Is this tested?
You'd have to inherit this in `lib/default.nix` for this to work. This way it blocks the unstable channel on (our) Hydra:
```
in job ‘nixos.iso_minimal.x86_64-linux’:
error: undefined variable 'mkImageMediaOverride'

       at /nix/store/g9jmgxliqgwdafl1d7x6isym1qmi076z-nixpkgs-patched/nixos/modules/installer/cd-dvd/installation-cd-base.nix:36:17:

           35|   swapDevices = mkImageMediaOverride [ ];
           36|   fileSystems = mkImageMediaOverride config.lib.isoFileSystems;
             |                 ^
           37|

in job ‘nixos.tests.boot.biosCdrom.x86_64-linux’:
error: undefined variable 'mkImageMediaOverride'

       at /nix/store/g9jmgxliqgwdafl1d7x6isym1qmi076z-nixpkgs-patched/nixos/modules/installer/cd-dvd/installation-cd-base.nix:36:17:

           35|   swapDevices = mkImageMediaOverride [ ];
           36|   fileSystems = mkImageMediaOverride config.lib.isoFileSystems;
             |                 ^
           37|
```

**Edit** it breaks on the [upstream Hydra](https://hydra.nixos.org/jobset/nixos/unstable-small#tabs-errors) as well
