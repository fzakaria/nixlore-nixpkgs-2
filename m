From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Iwd: fix cross compilation
Date: Sun, 27 Dec 2020 12:50:25 +0000
Message-ID: <107712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107712
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit d24918b70e5aaa41aaa55b393cd1341377acfb00
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Dec 27 13:45:46 2020 +0100

    iwd: fix cross compilation

    This derivation uses wrapPython to wrap some "test scripts" that are
    shipped in the "test" output.

    As these test scripts require gobject-introspection, which doesn't
    cross-compile at all, let's only patch and ship them when not
    cross-compiling.

commit 52261c4c2754ce26098eef93dd9354d3b6b4ef88
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Dec 27 13:18:05 2020 +0100

    ell: fix cross compilation

    The current `fix-dbus-tests.patch` uses automake and pkgconfig to figure
    out the path of `dbus-daemon`. This fails when cross-compiling, as
    tests aren't run (and `checkInputs`) not available.

    Instead of doing this, we can simply teach the tests to pick up
    dbus-daemon from $PATH. This was also sent upstream in
    https://lists.01.org/hyperkitty/list/ell@lists.01.org/thread/SQEZAIS2LZXSXGTXOW3GTAM5ZPXRLTN4/.

###### Motivation for this change
Cross-compile NixOS with iwd.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107712
base-commit: b5bf9da14d28952b2b88a4c51d556014e2d69397
