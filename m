From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 18:36:36 +0000
Message-ID: <135568.rc695105578@nixpkgs.nixlore.dev>
In-Reply-To: <135568.rc695104343@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.rc695104343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695105578
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -609,6 +620,86 @@ in
> [...]
> +        # that 'zpool online -e' supports. Thus, we've implemented a
> +        # bit of a strange approach of highlighting just devices.
> +        # See: https://github.com/openzfs/zfs/issues/12505
> +        script = let
> +          magicIdentifier = "NIXOS-ZFS-ZPOOL-DEVICE-IDENTIFIER-37108bec-aff6-4b58-9e5e-53c7c9766f05";
> +          zpoolScripts = pkgs.writeShellScriptBin "device-highlighter" ''
> +            # This UUID has been chosen at random and is to provide a
> +            # collision-proof, predictable token to search for

Ahh right, good point, I think either is fine then
