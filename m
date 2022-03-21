From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 14:37:23 +0000
Message-ID: <164943.rc831180732@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r831180732
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,366 @@
> [...]
> +  modulesClosure = pkgs.makeModulesClosure {
> +    rootModules = config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules;
> +    kernel = modulesTree;
> +    firmware = firmware;
> +    allowMissing = false;
> +  };
> +
> +  emergencyEnv = pkgs.buildEnv {

I find this to be highly misleading because it's not only used for emergency cases. Either rename it to something else or make it only be used for emergencies.
