From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 10:47:07 +0000
Message-ID: <207061.c1361156204@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-1361156204
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building stdenv comes up with some errors (that are probably not fatal only because shell is terrible):
```
gnum4> /nix/store/6j095nxqj7qylwbbp4m00kb640gca06x-generate-ld-cache.sh: line 5: ldd: command not found
xz> /nix/store/6j095nxqj7qylwbbp4m00kb640gca06x-generate-ld-cache.sh: line 5: ldd: command not found
zlib> /nix/store/6j095nxqj7qylwbbp4m00kb640gca06x-generate-ld-cache.sh: line 5: ldd: command not found
gettext> ldd: $warning: you do not have execution permission for `/nix/store/w8dzi3li1zx3dnpsilp3s9wah18g0f2b-gettext-0.21/lib/preloadable_libintl.so'
# etc
```
might be better to add this hook to the final linux stdenv stage only.

cross-building an armv7 test system from scratch fails at python:
```
error: builder for '/nix/store/2wx96x4ci01yw9p2wi3ad1kg78wijnp1-python3-3.10.9-env.drv' failed with exit code 1;
       last 1 log lines:
       > error: collision between `/nix/store/lc038xi6in0x4i11ypm4dcbhg1lla2ny-dtc-1.6.1/etc/ld.so.cache' and `/nix/store/yyvlli12hj3i442ww29pdcbmvdg2kh0k-python3-3.10.9/etc/ld.so.cache'
       For full logs, run 'nix log /nix/store/2wx96x4ci01yw9p2wi3ad1kg78wijnp1-python3-3.10.9-env.drv'.
```
buildEnv (and presumably symlinkJoin and friends) don't seem to like the approach :(

**edit**
cross-building does not look like it's going so well:
```
nix> /nix/store/6j095nxqj7qylwbbp4m00kb640gca06x-generate-ld-cache.sh: line 41: /nix/store/1ff0pbnn4jx6amdf9jxn0y0i39v02ngm-glibc-armv7l-unknown-linux-gnueabihf-2.35-224-bin/bin/ldconfig: cannot execute binary file: Exec format error
```
