From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.numpy: 1.19.4 -> 1.20.1
Date: Tue, 02 Feb 2021 17:53:07 +0000
Message-ID: <111671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111671
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://numpy.org/devdocs/release/1.20.0-notes.html

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

-----------

Based on https://github.com/joblib/joblib/pull/1136 (and my testing), there's an incompatibility between numpy 1.20 and joblib <= 1.0, so I've also bumped joblib in this PR as well.

I did not rebuild everything since there are quite a lot of downstream packages that depend on `numpy`, but I did to a random selection of 62 packages:
```
NIXPKGS_ALLOW_BROKEN=1 nix build -f .  python39Packages.pyrr python39Packages.pysptk python39Packages.pysqueezebox python39Packages.pysrim python39Packages.pyssim python39Packages.pystray python39Packages.pytesseract python39Packages.pytest-aiohttp python39Packages.pytest-arraydiff python39Packages.pytest-black python39Packages.pytest-doctestplus python39Packages.pytest-filter-subpackage python39Packages.pytest-httpbin python39Packages.pytest-mpl python39Packages.pytest-randomly python39Packages.pytest-sanic python39Packages.pytest-vcr python39Packages.python-engineio python39Packages.python-miio python39Packages.python-mystrom python39Packages.python-opendata-transport python39Packages.python-socketio python39Packages.pytools python39Packages.pytorch python39Packages.pytorch-lightning python39Packages.pytorch-metric-learning python39Packages.pyuavcan python39Packages.pywbem python39Packages.pyworld python39Packages.pyxeoma python39Packages.py_stringmatching python39Packages.qdldl python39Packages.qimage2ndarray python39Packages.qrcode python39Packages.quantities python39Packages.rainbowstream python39Packages.rasterio python39Packages.regenmaschine python39Packages.regional python39Packages.reikna python39Packages.reportlab python39Packages.resampy python39Packages.ripser python39Packages.rising python39Packages.roboschool python39Packages.rtmixer python39Packages.s3fs python39Packages.sasmodels python39Packages.scapy python39Packages.scikit-fmm python39Packages.scikit-optimize python39Packages.scikit-tda python39Packages.scipy python39Packages.scrapy-deltafetch python39Packages.scrapy-fake-useragent python39Packages.scrapy-splash python39Packages.scs python39Packages.seabreeze python39Packages.seekpath python39Packages.seqdiag python39Packages.shapely python39Packages.sharedmem --keep-going
```
The failures are:
 - python39Packages.rainbowstream: Also broken currently on hydra staging.
 - python39Packages.fixtures. Also broken on currently on hydra staging.
 - python39Packages.sasmodels: Also broken currently on hydra staging.
 - python39Packages.scikitlearn: Not sure why. I think these are new failures not on staging though.

 This is the scikit-learn failure: https://gist.github.com/rmcgibbo/21392d1c75d2c0809533bc3a97dce4ba

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111671
base-commit: 13d21d9eb936315c98a690e958e7c22f7e036042
