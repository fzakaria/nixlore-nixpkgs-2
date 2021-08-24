From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 16:49:48 +0000
Message-ID: <135568.rc695030108@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695030108
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -633,23 +633,39 @@ in
> [...]
> +          # Put our device-highlighter script it to the PATH
> +          export ZPOOL_SCRIPTS_PATH=${zpoolScripts}/bin
>  
> -          for device in $(zpool list -vH "$pool" | awk '($10 = "ONLINE") {print $1;}'); do
> -            echo "Attempting to expand $device of $pool"
> -            zpool online -e "$pool" "$device" || true
> +          # Enable running our precisely specified zpool script as root
> +          export ZPOOL_SCRIPTS_AS_ROOT=1

Since I was a bit skeptical of this, I looked up why it's necessary:

```
Allow a privileged user to run zpool
status/iostat -c.  Normally, only unprivileged
users are allowed to run -c.
```

(basically, we wouldn't be able to run the "marker" script without this)
