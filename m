From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Mon, 21 Feb 2022 16:56:12 +0000
Message-ID: <161253.rc811306610@nixpkgs.nixlore.dev>
In-Reply-To: <161253.patch.8ea2f75b72e1@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.patch.8ea2f75b72e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r811306610
X-GitHub-Login: Mic92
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

Just for reference. We could a similar approach like in build-vm: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/build-vm.nix#L12
to make the system.build.kexecBoot available by default without having to import a profile.
