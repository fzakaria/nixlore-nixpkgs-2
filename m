From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Mon, 15 Mar 2021 18:44:13 +0000
Message-ID: <116455.rc594596144@nixpkgs.nixlore.dev>
In-Reply-To: <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev> <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#discussion_r594596144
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

Maybe add this to the above `inherit (config.boot) systemdExecutable` instead of having a separate one?
