From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxKernels.kernels.linux_xanmod: 5.15.40 -> 5.15.43
Date: Sun, 05 Jun 2022 16:40:05 +0000
Message-ID: <175917.rc889711361@nixpkgs.nixlore.dev>
In-Reply-To: <175917.patch.58b3f6693151@nixpkgs.nixlore.dev>
References: <175917@nixpkgs.nixlore.dev> <175917.patch.58b3f6693151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175917#discussion_r889711361
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -24,48 +24,51 @@ let
> [...]
> -      CFS_BANDWIDTH = lib.mkForce (option no);
> -      RT_GROUP_SCHED = lib.mkForce (option no);
> -      SCHED_AUTOGROUP = lib.mkForce (option no);
> +    structuredExtraConfig =
> +      with lib.kernel;
> +      with (lib.kernel.whenHelpers version);
> +      {
> +        # removed options

one final thing, since I saw that `-Werror` was enforced by default

```suggestion
        # TODO: remove this once https://github.com/NixOS/nixpkgs/pull/175433 is in master
        WERROR = no;

        # removed options
```
