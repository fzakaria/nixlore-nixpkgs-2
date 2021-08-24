From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 16:51:20 +0000
Message-ID: <135568.rc695031173@nixpkgs.nixlore.dev>
In-Reply-To: <135568.rc694963099@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.rc694963099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695031173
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

A much better solution (if a bit... gross).
