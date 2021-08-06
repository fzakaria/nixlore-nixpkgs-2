From: "thirusk86" <thirusk86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error install poetry with pythonPackages39
Date: Fri, 06 Aug 2021 09:09:59 +0000
Message-ID: <132874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132874
X-GitHub-Login: thirusk86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Getting error when install poetry package to python39 packages.


### Steps to reproduce

Add poetry to python39 package as below

```
(python39.withPackages (ps: with ps; [
        pip
        powerline
        pygments
        pylint
        pynvim
        poetry
      ]))
```


## Technical details

```
error: builder for '/nix/store/xij5kz6bq36snz14w4s0d70h6vxs4azk-python3-3.9.4-env.drv' failed with exit code 25;
       last 1 log lines:
       > collision between `/nix/store/9wv5yqw8g8yx2wyzjnn530rdqb0swm1p-python3.9-poetry-core-1.0.3/lib/python3.9/site-packages/poetry/__pycache__/__init__.cpython-39.pyc' and `/nix/store/4lhfsjvkndjcvkf2rcmzg83y1z1p98m4-python3.9-poetry-1.1.6/lib/python3.9/site-packages/poetry/__pycache__/__init__.cpython-39.pyc'
       For full logs, run 'nix log /nix/store/xij5kz6bq36snz14w4s0d70h6vxs4azk-python3-3.9.4-env.drv'.
error: 1 dependencies of derivation '/nix/store/566pgyiwz96k1xzap9wpyrp9l190xyhm-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wl1yarilmx6smbnh692r5qcrx77xkg7g-python3-3.9.4-env-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cq37nrfrayk5613la16mlnaqvc95rvwg-home-manager-generation.drv' failed to build
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.20210804.465daf7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(USER): `"home-manager-21.05"`
 - channels(root): `"nixos-21.05.1790.382039c05a1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132874
