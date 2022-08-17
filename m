From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 13:03:47 +0000
Message-ID: <186834.rc947904357@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#discussion_r947904357
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -176,7 +176,9 @@ in
>  
>      hardware.nvidia.package = lib.mkOption {
>        type = types.package;
> -      default = config.boot.kernelPackages.nvidiaPackages.stable;
> +      default = with config.boot.kernelPackages.nvidiaPackages; if config.nixpkgs.system != "i686-linux"
> +        then stable
> +        else legacy_390;

```suggestion
      default = config.boot.kernelPackages.nvidiaPackages.stable;
```
Instead of checking here for "i686-linux" would be better to check where currently has the warning, so the warning can be removed, and proper package suggested instead.
