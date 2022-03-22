From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Tue, 22 Mar 2022 10:21:03 +0000
Message-ID: <164943.rc832004717@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc831180732@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc831180732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r832004717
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

`extraUtils` :P 
NixOS calls it `path` (as in `system.build.path`) but I don't like it because it's not clear whether this is `$PATH` or the path of the system.
What about `initrdBin`? Or just `bin` (since it's already in the initrd file)?
