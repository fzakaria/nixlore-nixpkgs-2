From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flexget: cannot import name 'relation' from 'sqlalchemy.orm'
Date: Sun, 19 Mar 2023 14:49:17 +0000
Message-ID: <222029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222029
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using the latest flexget, when run it has issues with sqlalchemy.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add flexget to the list of installed system packages
2. rebuild
3. run flexget (or just flexget check)

It throws a lot of errors like:

```
ImportError: cannot import name 'relation' from 'sqlalchemy.orm' (/nix/store/i8316ag8a8bqcqb14c9pj7a02wss56ak-python3.10-SQLAlchemy-2.0.4/lib/python3.10/site-packages/sqlalchemy/orm/__init__.py)
2023-03-19 15:46:20 CRITICAL plugin                        Plugin `flexget.plugins.input.sceper` failed to import dependencies
```

And hence it things the config file is garbage and won't process.

### Expected behavior
Passing the config and no errors throwing


### Notify maintainers
@marsam 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05.git.b573a7f6948M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222029
