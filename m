From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 10:11:44 +0000
Message-ID: <244907.rc1271419729@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271341194@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271341194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271419729
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,66 @@
> [...]
> +      '';
> +    };
> +    boot.loader.enabled = mkOption {
> +      type = types.enum [
> +        "systemd-boot"
> +        "grub"
> +        "generic-extlinux-compatible"
> +      ];

Is the point to pick a single bootloader?
In that case I'd do something like samueldr's suggestion, but using option type merging instead.

`loader.nix`
```nix
options.loader = mkOption {
  type = lib.types.enum [];
  description = ''
    Which bootloader to install.
  '';
}
```

`grub.nix`
```nix
options.loader = mkOption {
  type = lib.types.enum ["grub"];
}
```

`systemd-boot.nix`
```nix
options.loader = mkOption {
  type = lib.types.enum ["systemd-boot"];
}
```

When all three modules are loaded, the types are merged such that the enum is allows the union of all values.

> This will break doc evaluation

I wouldn't be sure of that. You can have some dependencies on `config` in your types and descriptions etc, unless they depend on things that aren't available during doc evaluation, such as `pkgs` in NixOS iirc. You do have to be careful not to include default values in a way that suggests they're unchangeable, but that's not a problem here I think.
