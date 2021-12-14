From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.6-0 -> 1.2.7-0
Date: Tue, 14 Dec 2021 02:38:01 +0000
Message-ID: <149497.c993100533@nixpkgs.nixlore.dev>
In-Reply-To: <149497@nixpkgs.nixlore.dev>
References: <149497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149497#issuecomment-993100533
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, building the etc package in isolation, I am able to build a cfg:
```bash
$ nix-build -I nixpkgs=../nixpkgs_latest -E 'with (import <nixpkgs> {config={allowUnfree = true; };}); (pkgs.callPackage ../nixpkgs_latest/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix { netDevices = [{name="a"; model="ADS-1200"; nodename="BRW0080927AFBCE";}]; })'
$ cat ./result/etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg 
DEVICE=a , "ADS-1200" , 0x4f9:0x459 , NODENAME=BRW0080927AFBCE 
```
So `brscan5_etc_files.nix` is not what actually prevents me from observing a proper `/etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg` file.
```
