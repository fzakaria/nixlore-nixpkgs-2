From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3 -m venv` creates virtualenv with read-only files that cannot be replaced
Date: Wed, 30 Sep 2020 09:49:08 +0000
Message-ID: <99156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99156
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `python3 -m venv` to _re_-initialize a virtualenv (previously created with the same `python3 -m venv` command) fails because the `activate` scripts in the virtualenv are created _read-only_.

**To Reproduce**
Steps to reproduce the behavior:
```shell
$ python3 -m venv foo
$ ls -l foo/bin/
total 32
-r--r--r-- 1 jherland users 2206 Sep 30 11:22 activate
-r--r--r-- 1 jherland users 1262 Sep 30 11:22 activate.csh
-r--r--r-- 1 jherland users 2414 Sep 30 11:22 activate.fish
-rwxr-xr-x 1 jherland users  261 Sep 30 11:22 easy_install
-rwxr-xr-x 1 jherland users  261 Sep 30 11:22 easy_install-3.7
-rwxr-xr-x 1 jherland users  243 Sep 30 11:22 pip
-rwxr-xr-x 1 jherland users  243 Sep 30 11:22 pip3
-rwxr-xr-x 1 jherland users  243 Sep 30 11:22 pip3.7
lrwxrwxrwx 1 jherland users    7 Sep 30 11:22 python -> python3
lrwxrwxrwx 1 jherland users   39 Sep 30 11:22 python3 -> /home/jherland/.nix-profile/bin/python3
$ python3 -m venv foo
Error: [Errno 13] Permission denied: '/path/to/cwd/foo/bin/activate.fish'
```
**Expected behavior**
Re-running `python3 -m venv foo` should not fail to re-initialize the given virtualenv. Current workaround is to run `$ python3 -m venv --clear foo` which wipes the virtualenv and forces you to pip-install everything again.

**Notify maintainers**

@FRidh

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 20.03.3021.5659cb448e9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(jherland): `"home-manager-20.03, unstable-20.09pre234399.0260f04fe25"`
 - channels(root): `"nixos-20.03.2520.add5529b3ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python3
  - python36
  - python37
  - python38
  - python39
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99156
