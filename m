From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Fri, 28 Apr 2023 00:29:25 +0000
Message-ID: <228586.c1526811628@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1526811628
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that `WLR_DRM_DEVICES=/dev/dri/card0` is correct:
```console
$ l /dev/dri/by-path/
total 0
drwxr-xr-x 2 root root  80 Apr 28 02:21 .
drwxr-xr-x 3 root root 100 Apr 28  2023 ..
lrwxrwxrwx 1 root root   8 Apr 28 02:21 pci-0000:0b:00.0-card -> ../card0
lrwxrwxrwx 1 root root  13 Apr 28 02:21 pci-0000:0b:00.0-render -> ../renderD128

$ nix-shell -p pciutils --run "sudo lspci -Dnn | grep VGA"
0000:0b:00.0 VGA compatible controller [0300]: Advanced Micro Devices, Inc. [AMD/ATI] Navi 21 [Radeon RX 6800/6800 XT / 6900 XT] [1002:73bf] (rev c1)
0000:0c:00.0 VGA compatible controller [0300]: NVIDIA Corporation GP106 [GeForce GTX 1060 6GB] [10de:1c03] (rev a1)
```
