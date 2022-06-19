From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uboot-builder: allow setting specific dtb
Date: Sun, 19 Jun 2022 19:16:26 +0000
Message-ID: <169297.rc901146961@nixpkgs.nixlore.dev>
In-Reply-To: <169297.patch.84157d75b64c@nixpkgs.nixlore.dev>
References: <169297@nixpkgs.nixlore.dev> <169297.patch.84157d75b64c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169297#discussion_r901146961
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
> @@ -4,13 +4,16 @@ with lib;
> [...]
>    builderUboot = import ./uboot-builder.nix { inherit pkgs configTxt; inherit (cfg) version; };
>    builderGeneric = import ./raspberrypi-builder.nix { inherit pkgs configTxt; };
>  
>    builder =
>      if cfg.uboot.enable then
> -      "${builderUboot} -g ${toString cfg.uboot.configurationLimit} -t ${timeoutStr} -c"
> +      "${builderUboot} -g ${toString cfg.uboot.configurationLimit} -t ${timeoutStr}"
> +        + lib.optionalString (dtCfg.name != null) " -n ${dtCfg.name}"

`dtCfg.name` is now an arbitrary user-provided string, so best use `lib.strings.escapeShellArg`.

Better yet, always sanitze:
```
builder = escapeShellArgs (
  if cfg.uboot.enable then [
    builderUboot
    "-g" "${toString cfg.uboot.configurationLimit}"
    "-t" timeoutStr
  ] ++ lib.optionals (dtCfg.name != null) [
    "-c" dtCfg.name
  ]  else [
    builderGeneric
    "-c"
  ]
);
```
