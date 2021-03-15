From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Mon, 15 Mar 2021 18:42:54 +0000
Message-ID: <116455.rc594595315@nixpkgs.nixlore.dev>
In-Reply-To: <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev> <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#discussion_r594595315
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -20,6 +20,11 @@ let
>        pkgs.util-linux
>      ] ++ lib.optional useHostResolvConf pkgs.openresolv);
>      fsPackagesPath = lib.makeBinPath config.system.fsPackages;
> +    inherit (config.boot) extraSystemdUnitPaths;
> +    systemdUnitPathEnvVar = lib.optionalString (config.boot.extraSystemdUnitPaths != [])
> +      ("SYSTEMD_UNIT_PATH="
> +      + builtins.concatStringsSep ":" config.boot.extraSystemdUnitPaths
> +      + ":");

The trailing `:` confused me briefly before looking it up. Would it be prudent to document the reason it's necessary?

From the `systemd.unit` manpage: "If `$SYSTEMD_UNIT_PATH` ends with an empty component ("`:`"), the usual unit load path will be appended to the contents of the variable."
