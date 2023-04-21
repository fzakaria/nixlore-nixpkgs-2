From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Fix hwdb conflict handling; build with systemdb-hwdb
Date: Fri, 21 Apr 2023 23:46:50 +0000
Message-ID: <227499.rc1174227011@nixpkgs.nixlore.dev>
In-Reply-To: <227499.rc1174181050@nixpkgs.nixlore.dev>
References: <227499@nixpkgs.nixlore.dev> <227499.rc1174181050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227499#discussion_r1174227011
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -160,7 +160,7 @@ let
>  
>        echo "Generating hwdb database..."
>        # hwdb --update doesn't return error code even on errors!
> -      res="$(${pkgs.buildPackages.udev}/bin/udevadm hwdb --update --root=$(pwd) 2>&1)"
> +      res="$(${config.systemd.package}/bin/systemd-hwdb --root=$(pwd) update 2>&1)"

@Artturin I made the requested change and moved to master. Thanks for your help!
