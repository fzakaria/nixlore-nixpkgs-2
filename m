From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 15:28:30 +0000
Message-ID: <135568.rc694963099@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r694963099
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -609,6 +620,74 @@ in
> [...]
> +        script = ''
> +          pool=$1
> +
> +          echo "Expanding all devices for $pool"
> +
> +          for device in $(zpool list -vH "$pool" | awk '($10 = "ONLINE") {print $1;}'); do
> +            echo "Attempting to expand $device of $pool"
> +            zpool online -e "$pool" "$device" || true

Is there a way to filter the devices that are collected? Maybe remove anything that matches the name of a pool, as well as the `raidz[1-9]` format? Or, remove anything that doesn't match `(ata|nvme|usb|.....)-.*`?

Alternatively (instead of `|| true`), print out a message assuaging any concerns that this is a fatal error or will otherwise affect the system's stability?

Maybe even an additional option specifying the devices to expand instead of manually detecting them...?
