From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Refering Python derivation results in non deterministic build failure
Date: Fri, 06 Aug 2021 20:03:26 +0000
Message-ID: <132927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132927
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell --check` fails on the following nix file:

```
{ pkgs ? import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixpkgs-21.05-darwin.tar.gz"; }) {} }:
let   x = 1;
in pkgs.python39.withPackages (p: with p; [ toml ])
```

> strip is /nix/store/xv566cag619p8yfy1qj1cpgir6v2ysrx-bootstrap-stage0-clang/bin/strip
> warning: rewriting hashes in '/nix/store/z58gy7qh5iyfyb355ssyjjwprm8hf2nm-bash-4.4-p23-dev'; cross fingers
> warning: rewriting hashes in '/nix/store/ax60cqfr9j8srci948igzd5g8mb38n32-bash-4.4-p23-doc'; cross fingers
> warning: rewriting hashes in '/nix/store/19l454hcqfdhcxwsw3xqdqrgdk11vlyp-bash-4.4-p23-info'; cross fingers
> warning: rewriting hashes in '/nix/store/7cbkyxs859sii3njh5d7daikwyxbkxrs-bash-4.4-p23-man'; cross fingers
> warning: rewriting hashes in '/nix/store/c9cxq1583a85bsq76q2rbnbiwwp7ygxr-bash-4.4-p23'; cross fingers
> derivation '/nix/store/7d8cfy7h96q27fz461fz3srvjczzw5b8-bash-4.4-p23.drv' may not be deterministic: output '/nix/store/c9cxq1583a85bsq76q2rbnbiwwp7ygxr-bash-4.4-p23' differs
> error: build of '/nix/store/16pb5gwzsyxy8k8irgbb1747xi3p9hhc-bash-interactive-4.4-p23.drv', '/nix/store/3zkfj7fg55hzhlv4h9z02rc2ri7i2f0v-python3.9-toml-0.10.2.drv', '/nix/store/4brydlxhxxgfqqdv0rqyv157g4gh86jp-builder.pl.drv', '/nix/store/6wbf413ady46q446yfaqw8x24bbzyiy6-stdenv-darwin.drv', '/nix/store/7d8cfy7h96q27fz461fz3srvjczzw5b8-bash-4.4-p23.drv', '/nix/store/7gak719ai2xv9vipg3dr8cfrdkdfp55h-perl-5.32.1.drv', '/nix/store/80a2vim3g6l2gzzi5d8rzyv86hcb2gl7-python3-3.9.4.drv', '/nix/store/j0h7ffk2jcf0zq41d0q08v9dk7lpps36-hook.drv' failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132927
