From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Wed, 23 Feb 2022 14:49:44 +0000
Message-ID: <161253.rc812972177@nixpkgs.nixlore.dev>
In-Reply-To: <161253.rc811306610@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.rc811306610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r812972177
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/kexec/kexec-boot.nix b/nixos/modules/installer/kexec/kexec-boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +{ pkgs
> +, modulesPath
> +, config
> +, ...
> +}:
> +{
> +  imports = [
> +    (modulesPath + "/installer/netboot/netboot-minimal.nix")

`extendModules` creates a clone of the current configuration, similar to `specialisations` with `inheritParentConfig = true`, except the clone isn't automatically wired into anything; it's just a value.

`nixos-rebuild build-vm` needs this because you're not booting your regular config, but rather an adaptation of it.

In the case of `kexecBoot`, this looks like a way of booting what you intend to be the regular config.
I don't see what would be the benefit of cloning the entire config and what changes you would make to it. It does have a performance cost, evaluating all modules twice.
