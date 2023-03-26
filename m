From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pre-commit clobbers python311 PYTHONPATH entries with references to python310 packages
Date: Sun, 26 Mar 2023 17:07:28 +0000
Message-ID: <223275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223275
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you install pre-commit alongside python311, the python311 site-packages directory disappears from the PYTHONPATH, which (I think) causes other packages to break.

`nix-shell --pure -p pkgs.python311 pkgs.pre-commit` has PYTHONPATH entries:
```
/nix/store/m006rlxdxfdjvcnp7a9dq63k9g7rlbab-python3.10-pre-commit-2.20.0/lib/python3.10/site-packages
/nix/store/7nmn7h4izvx59jj3bx03rii4gxvf5jcw-python3.10-cfgv-3.3.1/lib/python3.10/site-packages
/nix/store/nrbblrkb8qzk04wpjabxyrzcgj7kmms2-python3.10-six-1.16.0/lib/python3.10/site-packages
/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/site-packages
/nix/store/76lc8r362zijsrax0hqy6q255viqpdfb-python3.10-identify-2.5.12/lib/python3.10/site-packages
/nix/store/w3dyvcw8lmc2kxf5m9f48qaqjfbljwjw-python3.10-nodeenv-1.7.0/lib/python3.10/site-packages
/nix/store/6zh035j7znhpb33qcxyg8jbxxham5hry-python3.10-setuptools-65.3.0/lib/python3.10/site-packages
/nix/store/ms7lw8c9zm8fqx1h9614d4jri54dl8ld-python3.10-pyyaml-6.0/lib/python3.10/site-packages
/nix/store/aqgjg15az5da35ifv9rxr03355qjqdmq-python3.10-toml-0.10.2/lib/python3.10/site-packages
/nix/store/y4rvs95nml9prcl7bvv46k6s526i4zc5-python3.10-virtualenv-20.16.5/lib/python3.10/site-packages
/nix/store/h8nlfjirwcfz5y5khirgapjwhnzx4j8k-python3.10-backports-entry-points-selectable-1.2.0/lib/python3.10/site-packages
/nix/store/8hd25px048a3fsiw0nw17vy9yc987mxl-python3.10-distlib-0.3.6/lib/python3.10/site-packages
/nix/store/z91md4v0zn19l14ikjqng1a67x2kcynp-python3.10-filelock-3.8.0/lib/python3.10/site-packages
/nix/store/k0hgyiipf0rd8ccgg1kzx419jb4h69s4-python3.10-platformdirs-2.5.3/lib/python3.10/site-packages
```

Notice that the above list does not include any python 3.11 entries.  To get those you have to remove pre-commit (`nix-shell --pure -p pkgs.python311`):
```
/nix/store/xscl8kqmywwjvqv7l9i5j8xb4a9b655y-python3-3.11.1/lib/python3.11/site-packages
```

The actual problem that lead me here had to do with `pkgs.python311Packages.psycopg` being unable to satisfy its [runtime requirements](https://www.psycopg.org/docs/install.html#runtime-requirements).  The problem went away when I removed `pkgs.pre-commit`.

[I've documented that separately](https://github.com/MatrixManAtYrService/precommit-psycopg-bug), but haven't filed it as an issue yet.  I'm not 100% sure that PYTHONPATH is the issue, but it does seem like pre-commit is being a noisy neighbor in some way or another.

### Steps To Reproduce

Contrast the output of these commands:
```
nix-shell --pure -p pkgs.python311 pkgs.pre-commit
echo $PYTHONPATH
```
with the output of these...
```
nix-shell --pure -p pkgs.python311
echo $PYTHONPATH
```

### Expected behavior
I'm not sure, but whatever it is I don't think that installing pre-commit should hide `python3.11/site-packages`

### Notify maintainers

@borisbabic 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05pre442253.befc83905c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(matt): `"nixos"`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223275
