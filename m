From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Wed, 23 Feb 2022 21:57:43 +0000
Message-ID: <161253.rc813359309@nixpkgs.nixlore.dev>
In-Reply-To: <161253.rc811306610@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.rc811306610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r813359309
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

> we don't want to include `(modulesPath + "/installer/netboot/netboot-minimal.nix")` by default

That's right. We can't, because it's essentially a profile module outside the `profiles` directory. Profile-ness spreads to anything that imports it, as such modules contain not just options but configs that are enabled by default.


> but we want to provide `system.build.kexecBoot` by default.

If you can write the important parts of the profile as a non-profile module, you can have `system.build.kexecBoot` without `imports`-ing anything, and only a very minor, generally accepted performance impact.

Do you have a real world use case for generating two very similar configurations where you are both netbooting and booting in some other way, with minimal differences between the two?
