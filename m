From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zpool-auto-expand-partitions: init at 0.1.0, update auto-expand service
Date: Mon, 28 Mar 2022 20:07:04 +0000
Message-ID: <166130.rc836804301@nixpkgs.nixlore.dev>
In-Reply-To: <166130.patch.bd3e9c3d051f@nixpkgs.nixlore.dev>
References: <166130@nixpkgs.nixlore.dev> <166130.patch.bd3e9c3d051f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166130#discussion_r836804301
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -642,41 +642,14 @@ in
> [...]
> -          # This UUID has been chosen at random and is to provide a
> -          # collision-proof, predictable token to search for
> -          magicIdentifier = "NIXOS-ZFS-ZPOOL-DEVICE-IDENTIFIER-37108bec-aff6-4b58-9e5e-53c7c9766f05";
> -          zpoolScripts = pkgs.writeShellScriptBin "device-highlighter" ''
> -            echo "${magicIdentifier}"
> -          '';
> -        in ''
> +        path = [ pkgs.gawk cfgZfs.package pkgs.parted pkgs.cloud-utils pkgs.util-linux ];

(Missed this earlier)

Do we really need `cloud-utils` and `util-linux` in the path if we `substituteInPlace`d them in the actual `zpool-auto-expand-partitions` derivation?

Should we also substitute `parted` in that derivation?
