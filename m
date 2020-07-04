From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] lambdabot-core prevents nixpkgs-review from enumerating outputs
Date: Sat, 04 Jul 2020 10:10:39 +0000
Message-ID: <92256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92256
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Running nixpkgs-review without ofborg doesn't work on release-20.03 branch. This seems to have something to do with an override that refers to a non-existing `hslogger_1_3_0_0` attribute.

**To Reproduce**

```
# nix-env -f channel:nixos-20.03 -qaP --xml --out-path --arg config '{ allowBroken = true; }' --show-trace 1>/dev/null
unpacking 'https://nixos.org/channels/nixos-20.03/nixexprs.tar.xz'...
error: while querying the derivation named 'lambdabot-5.2':
while evaluating the attribute 'buildInputs' of the derivation 'lambdabot-5.2' at /nix/store/9yp59dk9f5jzqxbq38klv62yia5hszdg-nixexprs.tar.xz/pkgs/development/haskell-modules/generic-builder.nix:291:3:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'lambdabot-core-5.2' at /nix/store/9yp59dk9f5jzqxbq38klv62yia5hszdg-nixexprs.tar.xz/pkgs/development/haskell-modules/generic-builder.nix:291:3:
while evaluating 'getOutput' at /nix/store/9yp59dk9f5jzqxbq38klv62yia5hszdg-nixexprs.tar.xz/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /nix/store/9yp59dk9f5jzqxbq38klv62yia5hszdg-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:156:17, called from undefined position:
attribute 'hslogger_1_3_0_0' missing, at /nix/store/9yp59dk9f5jzqxbq38klv62yia5hszdg-nixexprs.tar.xz/pkgs/development/haskell-modules/configuration-common.nix:1215:114
```

**Expected**

```
# nix-env -f channel:nixpkgs-unstable -qaP --xml --out-path --arg config '{ allowBroken = true; }' --show-trace 1>/dev/null
unpacking 'https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz'...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92256
