From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: old/new swapped in `nix-build --check`?
Date: Fri, 26 Jun 2020 02:17:58 +0000
Message-ID: <91531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91531
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-built something that cache.nixos.org had built on Ubuntu without sandbox, and got this:

```
% git rev-parse HEAD
8c74f97c15d09cac2012a17e680dcf8086f0ee5e

% NIX_PATH=nixpkgs=. nix-build -A grass
these paths will be fetched (46.39 MiB download, 116.57 MiB unpacked):
  /nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass
copying path '/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass' from 'https://cache.nixos.org'...
/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass


% NIX_PATH=nixpkgs=. nix-build -A grass --check
checking outputs of '/nix/store/2jwsj8x6wv8wszywc24q0i978ir6nv2b-grass.drv'...
unpacking sources
unpacking source archive /nix/store/lyqnfxnilhwq4hbn3h01zg3mang5bqx0-source
...
strip is /nix/store/ydk00ssq4fyx78rpmdmq1hcmz0iw575f-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass/lib  /nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass/bin 
patching script interpreter paths in /nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass
/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass/grass76/tools/mkhtml.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18/bin/python"
/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass/grass76/gui/scripts/d.rast3d: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18/bin/python"
/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass/grass76/gui/scripts/d.wms: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18/bin/python"
/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass/grass76/config.status: interpreter directive changed from " /bin/sh" to "/nix/store/ypag3bh7y7i15xf24zihr343wi6x5i6g-bash-4.4-p23/bin/sh"
/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass/bin/.grass76-wrapped: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18/bin/python"
checking for references to /build/ in /nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass...
derivation '/nix/store/2jwsj8x6wv8wszywc24q0i978ir6nv2b-grass.drv' may not be deterministic: output '/nix/store/h825l674yxg4gb5ly88bjxy1gjqibx4v-grass' differs
error: build of '/nix/store/2jwsj8x6wv8wszywc24q0i978ir6nv2b-grass.drv' failed
```

Note here it says:

```
interpreter directive changed from "/usr/bin/env python" to "/nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18/bin/python"
```

That looks like it's the wrong way around, shouldn't it have changed from [proper store path] to `/usr/bin/env python`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91531
