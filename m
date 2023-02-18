From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Sat, 18 Feb 2023 20:07:16 +0000
Message-ID: <216886.c1435758905@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1435758905
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can get things to run, though the Pi Zero 2 needs help to keep from dying when running `nixos-rebuild switch` as it runs out of memory.

I've made a couple of tweaks:

1. Disable RPi Camera support and reduce VRAM to 16MB from the default of 128MB.

    edit `/run/media/${USER}/FIRMWARE/config.txt`:

    ```properties
    [pi02]
    kernel=u-boot-rpi3.bin
    # Give up VRAM for more Free System Memory
    # - Disable camera which automatically reserves 128MB VRAM
    start_x=0 
    # - Reduce allocation of VRAM to 16MB minimum for non-rotated (32MB for rotated)
    gpu_mem=16
    ```

2. Create a 2 GB swap file in root

    ```sh
    export SWAP_FILE=/swap
    # create a 2GB swap file
    if [ ! -f ${SWAP_FILE} ]; then
      sudo dd if=/dev/zero of=${SWAP_FILE} bs=100M count=20
      # format file as swap fs
      sudo mkswap -f ${SWAP_FILE}
    fi
    # activate swap file
    sudo swapon ${SWAP_FILE}
    echo
    ```

Still need to figure out permanent configuration, but at least with these I can rebuild without killing the Pi.
