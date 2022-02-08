From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: unstable-2021-06-06 -> unstable-2022-02-06
Date: Tue, 08 Feb 2022 17:58:45 +0000
Message-ID: <158516.c1032902534@nixpkgs.nixlore.dev>
In-Reply-To: <158516@nixpkgs.nixlore.dev>
References: <158516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158516#issuecomment-1032902534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the python package breaks
```
https://github.com/NixOS/nixpkgs/pull/158516

3 packages failed to build:
electrum-grs python310Packages.secp256k1 python39Packages.secp256k1

15 packages built:
echidna electron-cash electrum electrum-ltc haskellPackages.hevm jami-client-gnome jami-client-qt jami-daemon jami-libclient libbitcoin libbitcoin-client libbitcoin-explorer libbitcoin-network libbitcoin-protocol secp256k1
```
Error:
```
       > Traceback (most recent call last):
       >   File "/build/secp256k1-0.14.0/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 40, in <module>
       >     if [int(i) for i in setuptools_version.split('.')] < [3, 3]:
       >   File "setup.py", line 40, in <listcomp>
       >     if [int(i) for i in setuptools_version.split('.')] < [3, 3]:
       > ValueError: invalid literal for int() with base 10: 'post0'
       For full logs, run 'nix log /nix/store/5kv2bna6wb2163gyp9kx0qcb8s2wxqhq-python3.9-secp256k1-0.14.0.drv'.
```
Essentially, the package only expects numbers and dots in the version
