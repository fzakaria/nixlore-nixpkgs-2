From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lensfun can't update lens database
Date: Mon, 28 Sep 2020 13:26:42 +0000
Message-ID: <99009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99009
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`lensfun-update-data` fails requiring `python3` installed, and even then fails to load a necessary python module
```
$ lensfun-update-data
/usr/bin/env: ‘python3’: No such file or directory
```
```
$ nix-shell -p python3 --run lensfun-update-data
Traceback (most recent call last):
  File "/nix/store/cgcad5zjda9zpn0vlb30rbzpvd6cpcfr-lensfun-2020-09-25/bin/lensfun-update-data", line 46, in <module>
    import lensfun
ModuleNotFoundError: No module named 'lensfun'
```
**To Reproduce**

- Enter a shell with `lensfun` installed
- run `lensfun-update-data`
- Observe the above error

**Expected behavior**

The database in `.local/share/lensfun` is updated

**Additional context**

The lensfun derivation needs to install the generated python modules, and wrap the `lensfun-update-data` executable with a wrapper which provides `python3` and an appropriate `PYTHONPATH`

**Notify maintainers**

@enzime

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.09.git.4a755116d57 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/home/j/src/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - lensfun
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99009
