From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: colon-separated multi-device support
Date: Mon, 10 Jan 2022 00:02:13 +0000
Message-ID: <153095.rc780849531@nixpkgs.nixlore.dev>
In-Reply-To: <153095.patch.f363642de7b2@nixpkgs.nixlore.dev>
References: <153095@nixpkgs.nixlore.dev> <153095.patch.f363642de7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153095#discussion_r780849531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -81,30 +81,33 @@ ln -s /proc/mounts /etc/mtab # to shut up mke2fs
>  touch /etc/udev/hwdb.bin # to shut up udev
>  touch /etc/initrd-release
>  
> -# Function for waiting a device to appear.
> +# Function for waiting for device(s) to appear.
>  waitDevice() {
>      local device="$1"
> +    local IFS=':'

```suggestion
    # Split device string with : as separator, since bcachefs uses this for file systems with multiple devices, e.g. /dev/sda1:/dev/sda2:/dev/sda3
    local IFS=':'
```
