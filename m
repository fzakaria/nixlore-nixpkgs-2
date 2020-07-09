From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xarray missing setuptools from propagatedBuildInputs
Date: Thu, 09 Jul 2020 11:23:44 +0000
Message-ID: <92784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92784
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since [v0.15.1](https://github.com/pydata/xarray/commit/95e4f6c7a636878c94b892ee8d49866823d0748f), xarray has depended on setuptools, but this is not listed in the propagatedBuildInputs

### Steps to reproduce
```
$ nix-shell -p 'python3.withPackages (ps: [ps.xarray])' --run 'python3 -c "import xarray"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/v374lw5xk7fzmzpd2sznpi683jd4p2vl-python3-3.8.3-env/lib/python3.8/site-packages/xarray/__init__.py", line 1, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"                                       
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.50, NixOS, 20.09pre233323.dc80d7bc4a2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre233323.dc80d7bc4a2, home-manager"`
 - channels(josh): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92784
