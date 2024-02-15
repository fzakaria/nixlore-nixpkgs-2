From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Thu, 15 Feb 2024 19:27:11 +0000
Message-ID: <200830.c1947069866@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1947069866
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is a trigger for it?

It can be triggered by accessing `root://eospublic.cern.ch//eos/opendata/alice/2010/LHC10h/000138275/ESD/0000/AliESDs.root` with `XRootD.client.File()`. The iconic `Auth failed: Could not load authentication handler.` error message can be seen when `LD_LIBRARY_PATH` does not contain the library path of `xrootd`.

The following reproducer uses the experimental features `nix-command` and `flakes`, but classical-Nix equivalence should be easy to construct.

Preparation:
```
$ cd path/to/nixpkgs
$ git switch -d 3d695c171d8dbed8c7f80a23a56572f01c8304f1
```
```
$ nix run --impure --expr "let lib = import ./lib; pkgs = import ./. { }; in pkgs.python3.withPackages (ps: with ps; [ xrootd ])"
Python 3.11.7 (main, Dec  4 2023, 18:10:11) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import XRootD.client as client
>>> file = client.File()
>>> file.open("root://eospublic.cern.ch//eos/opendata/alice/2010/LHC10h/000138275/ESD/0000/AliESDs.root", flags=client.flags.OpenFlags.READ)
(<status: 3, code: 204, errno: 0, message: '[FATAL] Auth failed: Could not load authentication handler.', shellcode: 52, error: True, fatal: True, ok: False>, None)
>>> file.close()
(<status: 3, code: 204, errno: 0, message: '[FATAL] Auth failed: Could not load authentication handler.', shellcode: 52, error: True, fatal: True, ok: False>, None)
>>>

$ LD_LIBRARY_PATH="$(nix build --print-out-paths .#xrootd.out)/lib" nix run --impure --expr "let lib = import ./lib; pkgs = import ./. { }; in pkgs.python3.withPackages (ps: with ps; [ xrootd ])"
Python 3.11.7 (main, Dec  4 2023, 18:10:11) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import XRootD.client as client
>>> file = client.File()
>>> file.open("root://eospublic.cern.ch//eos/opendata/alice/2010/LHC10h/000138275/ESD/0000/AliESDs.root", flags=client.flags.OpenFlags.READ)
(<status: 0, code: 0, errno: 0, message: '[SUCCESS] ', shellcode: 0, error: False, fatal: False, ok: True>, None)
>>> file.close()
(<status: 0, code: 0, errno: 0, message: '[SUCCESS] ', shellcode: 0, error: False, fatal: False, ok: True>, None)
```
