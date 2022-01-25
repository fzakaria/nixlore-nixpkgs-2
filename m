From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch2: 2.13.7 -> 2.13.8
Date: Tue, 25 Jan 2022 11:20:36 +0000
Message-ID: <154407.r862141315@nixpkgs.nixlore.dev>
In-Reply-To: <154407@nixpkgs.nixlore.dev>
References: <154407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154407#pullrequestreview-862141315
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran:
```session
$ NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review pr 154407 -p catch2 -p imgbrd-grabber -p d-seams -p libkeyfinder -p fcppt -p libjson-rpc-cpp -p nuspell -p pc-ble-driver -p tiledb -p python39Packages.qiskit-aer -p python39Packages.rdkit -p luaformatter -p yuzu-mainline -p arc_unpacker -p irods -p grip-search
```
Result of `nixpkgs-review pr 154407` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.qiskit-aer

  15 packages built:

- arc_unpacker
- catch2
- d-seams
- fcppt
- grip-search
- imgbrd-grabber
- irods
- libjson-rpc-cpp
- libkeyfinder
- luaformatter
- nuspell
- pc-ble-driver
- python39Packages.rdkit
- tiledb
- yuzu-mainline

---

qiskit-aer failure is unrelated to catch2:
```session
builder for '/nix/store/d8rhpkwy7whzps0g95iijgp8kizyrjn5-python3.9-cvxpy-1.1.18.drv' failed with exit code 1; last 10 log lines:
    Stored in directory: /build/pip-ephem-wheel-cache-o60f07_r/wheels/03/e3/a5/7bc25d816b145645ae5ac1c2d0ca19372b182624fdfc03e416
  Successfully built cvxpy
  Finished creating a wheel...
  Finished executing pipBuildPhase
  installing
  Executing pipInstallPhase
  /build/cvxpy-1.1.18/dist /build/cvxpy-1.1.18
  Processing ./cvxpy-1.1.18-cp39-cp39-linux_x86_64.whl
  ERROR: Could not find a version that satisfies the requirement osqp>=0.4.1 (from cvxpy) (from versions: none)
  ERROR: No matching distribution found for osqp>=0.4.1
building '/nix/store/z4sgnlbhdwwn6yl90bxvvi4d0gc2yfwx-python3.9-retworkx-0.9.0.drv'...
building '/nix/store/xpvjjrhdmsk5nk5sswgv0hpy2qlybbly-python3.9-seaborn-0.11.2.drv'...
[2/244/249 built (1 failed), 142 copied (1845.7/1846.3 MiB), 745.7 MiB DL] building python3.9-retworkx-0.9.0 (buildPhase): 📦 Built source distribution to /build/source/target/wheels/rebuilding '/nix/store/pyr146gd2vp6kj5i2zfbhh7m5p8n9jjb-python3.9-qiskit-terra-0.19.1.drv'...
builder for '/nix/store/pyr146gd2vp6kj5i2zfbhh7m5p8n9jjb-python3.9-qiskit-terra-0.19.1.drv' failed with exit code 1; last 10 log lines:
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./qiskit_terra-0.19.1-cp39-cp39-linux_x86_64.whl
  Requirement already satisfied: python-constraint>=1.4 in /nix/store/xxzcl6crpkah8mg902vbpcx653m1gw8c-python3.9-python-constraint-1.4.0/lib/python3.9/site-packages (from qiskit-terra==0.19.1) (1.4.0)
  Requirement already satisfied: python-dateutil>=2.8.0 in /nix/store/xv4yqw5258yb4idgkws5yg0k7f9hwxy7-python3.9-python-dateutil-2.8.2/lib/python3.9/site-packages (from qiskit-terra==0.19.1) (2.8.2)
  ERROR: Could not find a version that satisfies the requirement stevedore>=3.0.0 (from qiskit-terra) (from versions: none)
  ERROR: No matching distribution found for stevedore>=3.0.0
cannot build derivation '/nix/store/bf5vlpxm4lxv8p48rd4fiykgmx2smihv-python3.9-qiskit-aer-0.10.2.drv': 2 dependencies couldn't be built
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
