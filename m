From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noxopsUnstable: dependency on python 2.7 Pillow (???)
Date: Wed, 10 Jun 2020 22:04:52 +0000
Message-ID: <90099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90099
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
nix-env -iA --show-trace nixos.nixops                                   ✔ 
installing 'nixops-1.7'
error: while evaluating the attribute 'drvPath' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:163:7:
while evaluating the attribute 'buildInputs' of the derivation 'nixops-1.7' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:107:3:
while evaluating the attribute 'out.outPath' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:156:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-datadog-0.36.0' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:107:3:
while evaluating 'getOutput' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/stdenv/generic/make-derivation.nix:157:17, called from undefined position:
while evaluating 'callPackageWith' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:117:35, called from /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/top-level/python-packages.nix:5089:12:
while evaluating 'makeOverridable' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:67:24, called from /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/python-modules/pillow/default.nix:1:1, called from /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:69:16:
while evaluating 'makeOverridablePythonPackage' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/top-level/python-packages.nix:31:37, called from /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/python-modules/pillow/default.nix:9:1:
while evaluating 'makeOverridable' at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:67:24, called from /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/top-level/python-packages.nix:33:12:
while evaluating anonymous function at /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:30:1, called from /nix/store/hkw623ci6mdlbik8g6zmj7k80kvmjcip-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:69:16:
Pillow-7.1.2 not supported for interpreter python2.7
```

**Expected behavior**
Nixops to be installed 


**Additional context**
I think the problem resides in `generic.nix` as the same problem arise with `nixopsUnstable`

**Notify maintainers**
@kamilchm @sorki 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.0, NixOS, 20.09pre228204.467ce5a9f45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200521_00b562c`
 - channels(paki): `""`
 - channels(root): `"nixos-20.09pre228622.029a5de0839"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
attribute:
  - nixops
  - nixopsUnstable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90099
