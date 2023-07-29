From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules/installer/sd-card/sd-image-mips64el.nix: init
Date: Sat, 29 Jul 2023 01:31:14 +0000
Message-ID: <194153.rc1278207221@nixpkgs.nixlore.dev>
In-Reply-To: <194153.patch.ed45b4a9965c@nixpkgs.nixlore.dev>
References: <194153@nixpkgs.nixlore.dev> <194153.patch.ed45b4a9965c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194153#discussion_r1278207221
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-mips64el.nix b/nixos/modules/installer/sd-card/sd-image-mips64el.nix
> @@ -0,0 +1,35 @@
> [...]
> +  services.xserver.libinput.enable = lib.mkForce false;
> +
> +  boot.consoleLogLevel = lib.mkDefault 7;
> +  boot.kernelParams = [ "console=ttyS0,115200" ];
> +  boot.initrd.includeDefaultModules = false;
> +
> +  nixpkgs.buildPlatform = builtins.currentSystem;
> +  nixpkgs.hostPlatform = lib.systems.examples.octeon;

I'm not sure I can review anything else, but there's at least this.

This would need to use `mips64el` (since it's the name of the file) or rename the file for `octeon`. I'd prefer targeting the generic `mips64el` and users needing octeon can provide a host platform.

But actually, with a bit more thought, SD/ISO builds should be made assuming native builds. Cross-compiling usage is done externally through configuring platforms. Look at all the other existing sd image configs. So actually removing the lines is the correct resolution here.

```suggestion
```
