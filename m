From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unbased paranoid thoughts about packages being fetched over HTTP
Date: Sat, 22 Jan 2022 11:14:32 +0000
Message-ID: <156157.c1019191149@nixpkgs.nixlore.dev>
In-Reply-To: <156157@nixpkgs.nixlore.dev>
References: <156157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156157#issuecomment-1019191149
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs:master# rg drvs/
pkgs/os-specific/linux/firmware/broadcom-bt-firmware/default.nix
11:    url = "http://download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/04/852bb503-de7b-4810-a7dd-cbab62742f09_7cf83a4c194116648d17707ae37d564f9c70bec2.cab";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/firmware/broadcom-bt-firmware/default.nix

it is not affected by MITM because nix will ensure that it matches the known hash

```
sha256 = "1b1qjwxjk4y91l3iz157kms8601n0mmiik32cs6w9b1q4sl4pxx9";
```
