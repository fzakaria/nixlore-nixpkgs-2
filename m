From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/varnish: compile `.vcl` to `.so` durung closure build
Date: Fri, 09 Sep 2022 19:02:00 +0000
Message-ID: <190540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190540
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `.vcl`-config and `gcc` are deployed to the target machine and build there.
The drawbacks are:
1. big closure size of edge nodes (which includes `gcc` and friends)
2. security implications of having `gcc` on edge nodes
3. reloading varnish includes `gcc` compilation which requires time (minutes for big configurations) and CPU cycles of edge nodes. That result in extended website downtimes

Varnish does support pre-compiling `.vcl`-config to `.so` [1], so the compilation can be done when system closure of an edge node is build. In addition to solving the three issues mentioned above it would allow to catch error earlier

1. https://varnish-misc.varnish-cache.narkive.com/cVwX4uXf/loading-and-using-already-compiled-vcl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190540
