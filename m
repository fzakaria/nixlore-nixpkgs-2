From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.7.2
Date: Sun, 24 Sep 2023 21:04:22 +0000
Message-ID: <256860.c1732668986@nixpkgs.nixlore.dev>
In-Reply-To: <256860@nixpkgs.nixlore.dev>
References: <256860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256860#issuecomment-1732668986
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are keen to try once again, here are the commands to run `gdallocationinfo.py`.

* Create nix shell
```
nix-shell -p "python3.withPackages(p: with p; [(gdal.overrideAttrs (final: prev: { doInstallCheck = false; })) numpy])" -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz
```

* Run `gdallocationinfo.py` in nix-shell
```
python $(dirname $(dirname $(which python)))/lib/python3.10/site-packages/osgeo_utils/samples/gdallocationinfo.py -b 1 -valonly byte.tif 0 0
```
