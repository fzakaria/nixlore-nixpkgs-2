From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Softcode bin tools...
Date: Tue, 05 Apr 2022 10:03:23 +0000
Message-ID: <167242.rc842602606@nixpkgs.nixlore.dev>
In-Reply-To: <167242.rc842539630@nixpkgs.nixlore.dev>
References: <167242@nixpkgs.nixlore.dev> <167242.rc842539630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167242#discussion_r842602606
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -342,8 +351,15 @@ in {
> [...]
>    config = mkIf (config.boot.initrd.enable && cfg.enable) {
>      system.build = { inherit initialRamdisk; };
> +
> +    boot.initrd.availableKernelModules = [ "autofs4" ]; # systemd needs this for some features
> +
>      boot.initrd.systemd = {
>        initrdBin = [pkgs.bash pkgs.coreutils pkgs.kmod cfg.package] ++ config.system.fsPackages;
> +      extraBin = {

Hmm but the thing is we already have `initrdBin` and are adding more tools to /bin :thinking: 

Maybe we should rename `initrdBin` as well
