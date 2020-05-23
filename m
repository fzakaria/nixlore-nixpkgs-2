From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37.withPackages has broken venv module
Date: Sat, 23 May 2020 20:00:19 +0000
Message-ID: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When using `python37.withPackages`, the standard library `venv` module doesn’t work.

**To Reproduce**

```console
$ rm -rf /tmp/ve
$ nix-shell -p 'python37.withPackages (ps: [])' --run 'python3 -m venv /tmp/ve'
Error: Command '['/tmp/ve/bin/python3.7', '-Im', 'ensurepip', '--upgrade', '--default-pip']' returned non-zero exit status 1.
```

**Additional context**

It works `--without-pip`, it works in `python37` without `withPackages`, and it works in `python38.withPackages`.

Rerunning the failing subcommand shows it apparently trying to overwrite `easy_install.py` in the store:

```console
$ nix-shell -p 'python37.withPackages (ps: [])' --run '/tmp/ve/bin/python3.7 -Im ensurepip --upgrade --default-pip'
Looking in links: /run/user/1000/tmpcqiiudf8
Collecting setuptools
Collecting pip
Installing collected packages: setuptools, pip
ERROR: Could not install packages due to an EnvironmentError: [Errno 30] Read-only file system: '/nix/store/2h620yac804z737kb98s5aqzmxqyxc8m-python3-3.7.7-env/lib/python3.7/site-packages/easy_install.py'
```

See #66366 for a related issue in `virtualenv`.

**Notify maintainers**

@FRidh 

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.09.git.3b336c18c2f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre226148.0f5ce2fac0c, nixos-20.03-20.03.1950.48723f48ab9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [python37]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88711
