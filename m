From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Sat, 25 Jul 2020 01:48:37 +0000
Message-ID: <91353.rc460349482@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc446120628@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc446120628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r460349482
X-GitHub-Login: 8573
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

While I don't wish to oppose the use of this Tera, I wonder whether the standard `fmt` module would be enough.  Was it already tried and determined not to suffice?  If not, here's [a rough but runnable sketch in the Rust Playground](https://play.rust-lang.org/?version=stable&mode=debug&edition=2018&gist=4381228a28c336c1e8bce0829d47268b) of how this could look.
