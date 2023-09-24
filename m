From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Sun, 24 Sep 2023 17:17:07 +0000
Message-ID: <251898.rc1335219231@nixpkgs.nixlore.dev>
In-Reply-To: <251898.patch.8da771560c5d@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev> <251898.patch.8da771560c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#discussion_r1335219231
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -121,8 +212,25 @@ in
> [...]
> +
> +        dtbSource = mkOption {
> +          default = "${cfg.kernelPackage}/dtbs";
> +          defaultText = literalExpression "\${cfg.kernelPackage}/dtbs";
> +          type = types.path;
> +          description = lib.mdDoc ''
> +            Path to dtb directory that overlays and other processing will be applied to. Uses
> +            device trees bundled with the Linux kernel by default. Will be ignored if {option}`hardware.deviceTree.dtsSource` is also specified.

Config options should _compose_ rather than conflict with each other. It should be possible for a user to combine all of these options in a useful way.

For example, suppose I want to produce an image supporting four boards:

- Board 1 has a device tree in the Linux kernel. I want to use the DTB from the compiled `kernelPackage`.
- Board 2 needs a compiled `dtb` from the vendor. I want to include that with `dtbSource`.
- Board 3 has my own `dts` that I need to build. I would use `dtsSource` for this.
- Board 4 also comes from my own `dts`. I want to specify `dtsSource` multiple times.
- Then, I might want to apply a `filter` on top to build images tailored to each board.

As a user, I would expect this to "just work". Each option should build upon others. Something like this:

- multiple `dtsSource` -> custom `dtbs` tree
- custom `dtbs` tree + user-supplied `dtbSource` + `${kernelPackage}/dtbs` -> combined `dtb` tree
- combined `dtb` tree + `filter` -> filtered `dtb` tree
- filtered `dtb` tree + `overlays` -> final `dtb` tree

All of these configs could have sensible defaults that can be overridden. But that override should be an _explicit choice_ by the user and preferably not automatic behavior behind the scenes, even if it is documented.

For example, the default value of `dtbSources` could include both `kernelPackages` dtbs and dtbs compiled from `dtsSource`. If a user doesn't want to include dtbs from `kernelPackages`, they could set `kernelPackages = null`.
