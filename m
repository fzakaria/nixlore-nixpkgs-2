From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Sat, 18 Feb 2023 15:30:00 +0000
Message-ID: <216886.c1435700450@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1435700450
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zhaofengli!

Tried the new_kernel variant...  still panics because of a typo.   

![image](https://user-images.githubusercontent.com/4991612/219873570-a6e8c0e1-476d-4f26-801f-c58156cdd32d.png)

The file expected by uboot is 

`/boot/nixos/dm53ipsnxinwkx2vmgmaxfh5rcl05hv9-linux-6.1.12-dtbs/broadcom/bcm2837-rpi-zero-2.dtb`

The file provided by the image has `-w` in it's name:

`/boot/nixos/dm53ipsnxinwkx2vmgmaxfh5rcl05hv9-linux-6.1.12-dtbs/broadcom/bcm2837-rpi-zero-2-w.dtb`

Copying the file:
```
cd /run/media/${USER}/NIXOS_SD/boot/nixos/dm53ipsnxinwkx2vmgmaxfh5rcl05hv9-linux-6.1.12-dtbs/broadcom
sudo cp bcm2837-rpi-zero-2-w.dtb bcm2837-rpi-zero-2.dtb
```

Allows it to boot :+1:  and wlan0 shows up (unlike with the RPi3 workaround above)... sweet!

![image](https://user-images.githubusercontent.com/4991612/219874219-3d432b3f-b9e3-4971-b619-ca611d3624bd.png)
