From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Tue, 13 Jun 2023 22:03:10 +0000
Message-ID: <213862.c1590083022@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1590083022
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like M115 introduces some initial Rust support (https://security.googleblog.com/2023/01/supporting-use-of-rust-in-chromium.html, https://bugs.chromium.org/p/chromium/issues/detail?id=1292038):
```
patchPhase completed in 34 seconds
configuring
ERROR at //build/config/rust.gni:126:24: Script returned non-zero exit code.
      rustc_revision = exec_script("//tools/rust/update_rust.py",
                       ^----------
Current dir: /tmp/nix-build-chromium-unwrapped-115.0.5790.13.drv-0/chromium-115.0.5790.13/out/Release/
Command: python3 /tmp/nix-build-chromium-unwrapped-115.0.5790.13.drv-0/chromium-115.0.5790.13/tools/rust/update_rust.py --print-package-version
Returned 1 and printed out:

The expected Rust version is 2a8221dbdfd180a2d56d4b0089f4f3952d8c2bcd-1-llvmorg-17-init-10134-g3da83fba-2 (or fallback 2a8221dbdfd180a2d56d4b0089f4f3952d8c2bcd-1-llvmorg-17-init-10134-g3da83fba-1 but the actual version is None
Did you run "gclient sync"?

See //BUILD.gn:17:1: whence it was imported.
import("//build/config/rust.gni")
^-------------------------------
error: builder for '/nix/store/bfw2ylczj124z0gckvkc28jnxaa55mgj-chromium-unwrapped-115.0.5790.13.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/1vnmnv1qalpkz71nflqnv6jk4ncz6i0h-chromium-beta-115.0.5790.13.drv' failed to build
```

This could be quite challenging for Nixpkgs - depending on how well Google handles it (since scripts like `update_rust.py` cannot make any network requests inside the Nix build sandbox (except for fixed-output derivations)).

Does someone have time and motivation to look into this?

@lorenz huge thanks for your analysis in https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1542927502 btw. I've credited you in https://github.com/primeos/nixpkgs/commit/16f87c4cdb1fe2388965cb5eb1f17e2d8192a0b9 - hope that's fine (I can also add you as co-author next time, if you want - alternatively you can of course also make a PR next time :wink:).
