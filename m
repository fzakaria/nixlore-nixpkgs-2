From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: use private tmp for service unit
Date: Sun, 06 Jun 2021 21:39:45 +0000
Message-ID: <125865.rc646191326@nixpkgs.nixlore.dev>
In-Reply-To: <125865.rc646165382@nixpkgs.nixlore.dev>
References: <125865@nixpkgs.nixlore.dev> <125865.rc646165382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125865#discussion_r646191326
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -251,6 +251,7 @@ in
>              RuntimeDirectory = "restic-backups-${name}";
>              CacheDirectory = "restic-backups-${name}";
>              CacheDirectoryMode = "0700";
> +            PrivateTmp = "yes";

Thanks for the suggestion - consistency is always preferred. For the sake of it, I looked up what's happening under the hood.

`PrivateTmp=` is not explicitly handled in [`systemd-unit-options.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd-unit-options.nix) and thus is just treated as generic unit option by [`toOption`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd-lib.nix#L106) which accepts anything (`"yes"` is [parsed by systemd as boolean](https://www.freedesktop.org/software/systemd/man/systemd.syntax.html#id-1.4.6)), but seems to lean towards a true `true` - I updated the PR accordingly.
