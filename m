From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Sat, 25 Jul 2020 06:57:37 +0000
Message-ID: <91353.rc460374585@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc446120628@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc446120628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r460374585
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/templates/hardware-configuration.nix.tera b/nixos/modules/installer/tools/nixos-generate-config/templates/hardware-configuration.nix.tera
> @@ -0,0 +1,29 @@
> [...]
> +{
> +  imports = {{ imports }};
> +
> +  boot.initrd.availableKernelModules = {{ initrd_available_kernel_modules }};
> +  boot.initrd.kernelModules = {{ initrd_kernel_modules }};
> +  boot.kernelModules = {{ kernel_modules }};
> +  boot.extraModulePackages = {{ module_packages }};
> +{%- for fs in filesystems %}

I think the size increase of tera is also due to other crates being linked in, which might end up using later as well i.e. serde. It's good to have an alternative but first I would prioritize finishing the prototype first.
