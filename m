From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 03:49:22 +0000
Message-ID: <178345.c1204723782@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204723782
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting
```nix
{
  boot.initrd.systemd.additionalUpstreamUnits = [ "systemd-backlight@.service" ];
  boot.initrd.services.udev.packages = [ config.systemd.package ];
}
```
do brings the unit up, but now it fails with `Failed to locate executable /nix/store/...-systemd-stage-1-251.3/lib/systemd/systemd-backlight: No such file or directory`, like a missing store path in the initrd.
