From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QMK tools update
Date: Sat, 30 Jan 2021 01:41:57 +0000
Message-ID: <109639.rc567177064@nixpkgs.nixlore.dev>
In-Reply-To: <109639.patch.85c87befd24f@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev> <109639.patch.85c87befd24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639#discussion_r567177064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29682,7 +29682,8 @@ in
>  
>    pentablet-driver = libsForQt5.callPackage ../misc/drivers/pentablet-driver { };
>  
> -  qmk_firmware = callPackage ../development/misc/qmk_firmware {
> +  qmk_cli = python3Packages.callPackage ../development/misc/qmk/cli.nix { };
> +  qmk_firmware = callPackage ../development/misc/qmk/firmware.nix {

```suggestion
  qmk-cli = python3Packages.callPackage ../development/misc/qmk/cli.nix { };

  qmk-firmware = callPackage ../development/misc/qmk/firmware.nix {
```

The pnames should be changed, too.
