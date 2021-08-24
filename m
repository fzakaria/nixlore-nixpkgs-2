From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 18:18:38 +0000
Message-ID: <135568.rc695092599@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695092599
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -609,6 +620,90 @@ in
> [...]
> +        # See: https://github.com/openzfs/zfs/issues/12505
> +        script = let
> +          zpoolScripts = pkgs.writeScriptBin "device-highlighter" ''
> +            #!/bin/sh
> +
> +            # This UUID has been chosen at random and is to provide a
> +            # collision-proof, predictable token to search for
> +            echo "NIXOS-ZFS-ZPOOL-DEVICE-IDENTIFIER-37108bec-aff6-4b58-9e5e-53c7c9766f05"

How about defining this magic string in the `let in` and using it in both places, so we can be sure it always matches.
