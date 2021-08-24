From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avr-gcc isn't built on Hydra due to exceeding the log limit
Date: Tue, 24 Aug 2021 21:59:27 +0000
Message-ID: <135605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135605
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgsCross.avr.buildPackages.binutils` and `pkgsCross.avr.buildPackages.gcc` fail in this fashion: <https://hydra.nixos.org/build/150135872>. This seems to have started to happen in December of last year (see <https://hydra.nixos.org/job/nixpkgs/cross-trunk/avr.buildPackages.gcc.x86_64-linux/all>).

This effectively means that using the avr toolchain in nixpkgs means re-compiling gcc on every channel update.

Not sure what is causing the log size, unfortunately there's no special hydra meta attr to change the log limit.

cc @matthewbauer @Ericson2314

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgsCross.avr.buildPackages.binutils pkgsCross.avr.buildPackages.gcc 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135605
