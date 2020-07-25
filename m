From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Sat, 25 Jul 2020 05:50:11 +0000
Message-ID: <91353.rc460369489@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc446120628@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc446120628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r460369489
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

I don't think it support loops? This is actually my only concern because we need to do string concatenation again which is not very readable. I will reconsider it later if the binary size is considered too large.
