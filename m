From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package converter
Date: Mon, 03 Oct 2022 09:26:25 +0000
Message-ID: <194176.c1265171264@nixpkgs.nixlore.dev>
In-Reply-To: <194176@nixpkgs.nixlore.dev>
References: <194176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194176#issuecomment-1265171264
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these should help:

```bash
$ rg "\.rpm\"" --files-with-matches
pkgs/misc/drivers/epson_201207w/default.nix
pkgs/misc/drivers/epson-201401w/default.nix
pkgs/misc/drivers/postscript-lexmark/default.nix
pkgs/misc/drivers/epson-escpr2/default.nix
pkgs/misc/drivers/dell-530cdn/default.nix
pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
pkgs/misc/drivers/epson-201106w/default.nix
pkgs/tools/filesystems/yandex-disk/default.nix
pkgs/tools/admin/realvnc-vnc-viewer/default.nix
pkgs/data/fonts/vegur/default.nix
pkgs/build-support/vm/default.nix
pkgs/development/libraries/science/math/mkl/default.nix
pkgs/development/embedded/fpga/lattice-diamond/default.nix
pkgs/applications/audio/hqplayer-desktop/default.nix
pkgs/servers/hqplayerd/default.nix
pkgs/applications/graphics/drawio/default.nix
pkgs/applications/graphics/sane/backends/dsseries/default.nix
pkgs/applications/science/medicine/aliza/default.nix
pkgs/applications/misc/gometer/default.nix
pkgs/applications/misc/snowsql/default.nix
pkgs/applications/networking/hpmyroom/default.nix
pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
pkgs/applications/networking/instant-messengers/bluejeans/update.sh
pkgs/applications/networking/instant-messengers/bluejeans/default.nix
pkgs/applications/networking/scaleft/default.nix
pkgs/applications/networking/remote/nice-dcv-client/default.nix
```

they range in difficulty, you probably want to pick something using `autoPatchelfHook`. maybe `pkgs/servers/hqplayerd/default.nix`
 ?

a from source build is preferred but if it's prohibitively hard then unpacking a deb or rpm is fine
