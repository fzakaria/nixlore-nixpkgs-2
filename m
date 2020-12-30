From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron-cash needs newer libsecp256k1
Date: Wed, 30 Dec 2020 11:18:47 +0000
Message-ID: <107960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107960
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`electron-cash` fails to load the `libsecp256k1` library due to missing symbols,
and thus the CashFusion functionality does not work on 2020.09

Likely it needs a newer version of the library, which has been already merged in master in #95801

**To Reproduce**
Steps to reproduce the behavior:
1. `electron-cash -v`
2. enable CashFusion

**Additional context**

```
> LD_DEBUG=all electron-cash -v |& grep libsecp
...
     19090:     symbol=secp256k1_schnorr_sign;  lookup in file=/nix/store/88m6ld2k18kb2h1y8gjkwij1g35xsvfv-secp256k1-2017-12-18/lib/libsecp256k1.so.0 [0]
     19090:     /nix/store/88m6ld2k18kb2h1y8gjkwij1g35xsvfv-secp256k1-2017-12-18/lib/libsecp256k1.so.0: error: symbol lookup error: undefined symbol: secp256k1_schnorr_sign (fatal)
     19090:     symbol=secp256k1_schnorr_verify;  lookup in file=/nix/store/88m6ld2k18kb2h1y8gjkwij1g35xsvfv-secp256k1-2017-12-18/lib/libsecp256k1.so.0 [0]
     19090:     /nix/store/88m6ld2k18kb2h1y8gjkwij1g35xsvfv-secp256k1-2017-12-18/lib/libsecp256k1.so.0: error: symbol lookup error: undefined symbol: secp256k1_schnorr_verify (fatal)
```

**Notify maintainers**
@lassulus @nyanloutre
@jonringer @arcz 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 20.09.2063.f900be57309 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107960
