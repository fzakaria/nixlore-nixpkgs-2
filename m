From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.matplotlib: fix darwin qhull
Date: Thu, 27 May 2021 04:57:52 +0000
Message-ID: <124568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124568
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Matplotlib was not correctly linking against the qhull library, causing
failing builds in downstream packages like cartopy
(https://hydra.nixos.org/build/144122509). Here is an example of this error message
```

self = <matplotlib.tri.triangulation.Triangulation object at 0x1271530a0>
x = array([-5.78687373, -5.15662016, -3.95340879])
y = array([49.96191974, 50.59217331, 50.87865221])
triangles = array([[0, 1, 2]], dtype=int32), mask = None

    def __init__(self, x, y, triangles=None, mask=None):
>       from matplotlib import _qhull
E       ImportError: dlopen(/nix/store/swqaz9n5rxnykx5wl1mfmalcc17q4as6-python3.8-matplotlib-3.4.1/lib/python3.8/site-packages/matplotlib/_qhull.cpython-38-darwin.so, 2): Library not loaded: lib/libqhull_r.8.0.dylib
E         Referenced from: /nix/store/swqaz9n5rxnykx5wl1mfmalcc17q4as6-python3.8-matplotlib-3.4.1/lib/python3.8/site-packages/matplotlib/_qhull.cpython-38-darwin.so
E         Reason: image not found

```
ZHF: #122042

This allow cartopy to build on Darwin.

cc @jonringer @veprbl @mredaelli

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124568
base-commit: 46fab2bfeef67e948a30861222bdba29e126ed25
