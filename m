From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Fri, 17 Mar 2023 09:03:32 +0000
Message-ID: <221535.c1473456295@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1473456295
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jnsgruk 
Ok, so the card driver is working as expected, only VA video decoding is missing.

Do this:
```
> nm -D /run/opengl-driver/lib/dri/radeonsi_drv_video.so | grep __vaDriver
```

if it returns nothing, the library has no "__vaDriverInit_1_16" function. Could be changes/regressions in mesa-22.3.5 then.

Btw:
```
> ls -la /run/opengl-driver/lib/dri/radeonsi_drv_video.so
lrwxrwxrwx 1 root root 93 Jan  1  1970 /run/opengl-driver/lib/dri/radeonsi_drv_video.so -> /nix/store/r6g53nl1gxi53d1l73fywdkz75fyls07-mesa-22.2.5-drivers/lib/dri/radeonsi_drv_video.so

> nm -D /run/opengl-driver/lib/dri/radeonsi_drv_video.so | grep __vaDriver
0000000000065140 T __vaDriverInit_1_16
```
22.11 here, running older version.
