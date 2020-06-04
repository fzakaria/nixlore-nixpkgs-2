From: "ldenefle" <ldenefle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build nrfutil on x86_64-darwin
Date: Thu, 04 Jun 2020 08:51:18 +0000
Message-ID: <89466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89466
X-GitHub-Login: ldenefle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have an issue when trying to build the nrfutil package on darwin. The build fails because for some reasons nix tries to build systemd which is not supported on `x86_64-darwin`. I fail to understand where that dependency comes from.

**To Reproduce**
Steps to reproduce the behavior:
1. build the package nrfutil from unstable on darwin
`nix-env -i nrfutil `

**Expected behavior**
The package should build as it is supposed to be `unix` compatible and it should not have a dependency to systemd.

**Additional context**
This is the exact debug output I have
```
installing 'nrfutil-5.2.0'
error: while evaluating the attribute 'drvPath' at /nix/store/k1vyfk6miawjhbiv6njfx4ix92zz5p8k-nixpkgs-20.09pre226586.571212eb839/nixpkgs/lib/customisation.nix:163:7:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'nrfutil-5.2.0' at /nix/store/k1vyfk6miawjhbiv6njfx4ix92zz5p8k-nixpkgs-20.09pre226586.571212eb839/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:107:3:
while evaluating the attribute 'buildInputs' of the derivation 'python2.7-pc-ble-driver-py-0.11.4' at /nix/store/k1vyfk6miawjhbiv6njfx4ix92zz5p8k-nixpkgs-20.09pre226586.571212eb839/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:107:3:
while evaluating the attribute 'handled' at /nix/store/k1vyfk6miawjhbiv6njfx4ix92zz5p8k-nixpkgs-20.09pre226586.571212eb839/nixpkgs/pkgs/stdenv/generic/check-meta.nix:251:7:
while evaluating 'handleEvalIssue' at /nix/store/k1vyfk6miawjhbiv6njfx4ix92zz5p8k-nixpkgs-20.09pre226586.571212eb839/nixpkgs/pkgs/stdenv/generic/check-meta.nix:147:38, called from /nix/store/k1vyfk6miawjhbiv6njfx4ix92zz5p8k-nixpkgs-20.09pre226586.571212eb839/nixpkgs/pkgs/stdenv/generic/check-meta.nix:252:14:
Package ‘systemd-245.5’ in /nix/store/k1vyfk6miawjhbiv6njfx4ix92zz5p8k-nixpkgs-20.09pre226586.571212eb839/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:295 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

```
**Notify maintainers**
@gebner 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 ```
- system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(blabla): `"darwin, home-manager-20.03, nixpkgs-20.09pre226586.571212eb839"`
 - nixpkgs: `/Users/blabla/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89466
