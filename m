From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btrfsutil Python module can't be imported
Date: Mon, 05 Dec 2022 19:40:40 +0000
Message-ID: <204672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204672
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`btrfsutil` Python module, corresponding to the `btrfs-progs` package and exposing its functionality in Python programs, fails to import, despite being included in `sys.path`.

### Steps To Reproduce
```console
$ export NIX_PATH=nixpkgs=$(nix flake metadata --json github:nixos/nixpkgs/nixos-unstable | jq -r .path)
$ nix-shell -p 'python3.withPackages (p: [p.btrfsutil])'
this derivation will be built:
  /nix/store/s4xrahq53rgw7mf85r0gq7qjnq3flnwl-python3-3.10.8-env.drv
building '/nix/store/s4xrahq53rgw7mf85r0gq7qjnq3flnwl-python3-3.10.8-env.drv'...
created 257 symlinks in user environment
[nix-shell:~]$ python3 -c "import sys; print('PYTHONPATH:', sys.path); import os; print ('Packages installed via nix-shell:', os.listdir(sys.path[-1])); import btrfsutil; print(btrfsutil)"
PYTHONPATH: ['', '/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python310.zip', '/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10', '/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/lib-dynload', '/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/site-packages', '/nix/store/9fa8msi2328aax20a5g0s9ny2b395gza-python3-3.10.8-env/lib/python3.10/site-packages']
Packages installed via nix-shell: ['README.txt', '__pycache__', '_sysconfigdata__linux_x86_64-linux-gnu.py', 'btrfsutil-6.0.2-py3.10-linux-x86_64.egg', 'sitecustomize.py']
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'btrfsutil'
```
### Expected behavior
`btrfsutil` module is imported successfully.

### Additional context
n/a

### Notify maintainers

 - @7c6f434c (as maintainer)
 - @lopsided98 (as the one who exposed the Python bindings)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.153, NixOS, 22.11 (Raccoon), 22.11.20221106.afe72b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/jph5g9gb1ss2fdw095iafc0qcpw0fnqy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204672
