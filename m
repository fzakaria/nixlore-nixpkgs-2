From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qweechat: drop
Date: Mon, 08 Mar 2021 10:56:11 +0000
Message-ID: <115400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Get rid of Python 2: https://github.com/NixOS/nixpkgs/issues/101964

Qweechat is broken on 20.09 (`python2Packages.pyside` marked as broken) and master:
```
$ qweechat
Traceback (most recent call last):
  File "/nix/store/bxprfvnxzwk73prm2ra18im3zzm2mgvs-qweechat-unstable-2016-07-29/bin/.qweechat-wrapped", line 6, in <module>
    from qweechat.qweechat import main
  File "/nix/store/bxprfvnxzwk73prm2ra18im3zzm2mgvs-qweechat-unstable-2016-07-29/lib/python2.7/site-packages/qweechat/qweechat.py", line 39, in <module>
    import qt_compat
  File "/nix/store/bxprfvnxzwk73prm2ra18im3zzm2mgvs-qweechat-unstable-2016-07-29/lib/python2.7/site-packages/qweechat/qt_compat.py", line 22, in <module>
    import sip
ImportError: No module named sip
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @bqv @RamKromberg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115400
base-commit: 4d51984bf440d007d4c42a4f1ca82e942afa47ab
