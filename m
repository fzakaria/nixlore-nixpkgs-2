From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime conflict for libpng in ROOT 6.22.08
Date: Wed, 19 May 2021 01:55:12 +0000
Message-ID: <123408.c843684894@nixpkgs.nixlore.dev>
In-Reply-To: <123408@nixpkgs.nixlore.dev>
References: <123408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123408#issuecomment-843684894
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a poorman's bisect with `nix-shell -I nixpkgs=<...> -p root --pure`:
```
Dec 26 2019  0b28198f23fab730a797e865e741d9fd8a50f1a3  Y  root: wrap python executables
Dec 20 2020  bb9b5c5b753e187177e687baded6a6a87a21fb1d  Y  Merge master into staging-next
Dec 20 2020  ce5f25d57e0864596a027655d3d62f1ccb25cbe4  Y  Merge pull request #107236 from marsam/update-postgresql-postgis
Dec 21 2020  7f0b9be7233d6f1dda4a7c21afe4961dfbb0450d  Y  python3Packages.msgpack: 1.0.0 -> 1.0.2
Dec 17 2020  7d6e0d532461eb7bdbddd55df3fdda5fc4dedfb7  N  root: 6.18.04 -> 6.20.08
```
I think the commit that breaks ROOT is 7d6e0d532461eb7bdbddd55df3fdda5fc4dedfb7. The commit immediately before that still has a working ROOT (6.18).

## 7d6e0d532461eb7bdbddd55df3fdda5fc4dedfb7
```
libpng warning: Application built with libpng-1.2.23 but running with 1.6.37
Warning in <TASImage::GetMask>: No image
libpng warning: Application built with libpng-1.2.23 but running with 1.6.37
Warning in <TASImage::GetMask>: No image
Error in <TGVScrollBar::TGVScrollBar>: arrow_*.xpm not found
```
