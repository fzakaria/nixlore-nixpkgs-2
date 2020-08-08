From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Sat, 08 Aug 2020 10:52:56 +0000
Message-ID: <94930.c670877220@nixpkgs.nixlore.dev>
In-Reply-To: <94930@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#issuecomment-670877220
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think it's linked but nixpkgs-review fails with
```
builder for '/nix/store/is15pq5q9s83qdzniasw5qcbl61gg0ah-python2.7-scikits.odes-2.6.1.drv' failed with exit code 2; last 10 log lines:
  ImportError while importing test module '/nix/store/2p2pbr3i0g66x802f9b2kgqccz42hc07-python2.7-scikits.odes-2.6.1/lib/python2.7/site-packages/scikits/odes/tests/test_user_return_vals_ida.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  test_user_return_vals_ida.py:5: in <module>
      from ..sundials.ida import StatusEnumIDA
  scikits/odes/sundials/ida.pyx:1: in init scikits.odes.sundials.ida
      ???
  E   ImportError: No module named scikits.odes.sundials.common_defs
  !!!!!!!!!!!!!!!!!!! Interrupted: 8 errors during collection !!!!!!!!!!!!!!!!!!!!
  =========================== 8 error in 0.45 seconds ============================
[3 built (1 failed), 63 copied (465.4 MiB), 109.3 MiB DL]
error: error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/6pf7pka6zgksbwbgnc1yxyr8j3wwq5ya-env.drv' failed to build
https://github.com/NixOS/nixpkgs/pull/94930
1 package failed to build:
python27Packages.scikits-odes

3 packages built:
python37Packages.scikits-odes python38Packages.scikits-odes sundials
```
Isn't adding `suitesparse` to buildInputs enough ?
