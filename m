From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All faust software fails to build: impure path in link
Date: Wed, 09 Sep 2020 11:39:01 +0000
Message-ID: <97531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97531
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Any software that is compiled using faust, fails at the installPhase:

```
impure path `/tmp/faust2lv2.OOEUWy/dualMonoAmp.lv2/dualMonoAmp.so' used in link
collect2: error: ld returned 1 exit status
```

Presumably caused by [these lines](https://github.com/NixOS/nixpkgs/blob/d8e5c6072a09b533a3c36326aae9ab53b8ac79f2/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L44-L45).

Similar issues:
https://github.com/NixOS/nixpkgs/issues/97420
https://github.com/NixOS/nixpkgs/issues/97520


**To Reproduce**
Steps to reproduce the behavior:
1. Check out a31736120c5 or later.
2. run ``nix-env -f $NIXPKGS -iA magnetophonDSP.CharacterCompressor``
3. get error.

**Expected behavior**
A clean install.


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.09pre242769.61525137fd1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(bart): `""`
 - channels(root): `"nixos-20.09pre242769.61525137fd1, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97531
