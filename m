From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cq-editor fails to build in nixpkgs-unstable
Date: Thu, 25 Jun 2020 11:09:30 +0000
Message-ID: <91483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91483
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
the cq-editor package fails to build with an error message that indicates a dependency (cadquery) does not work on python 3.8.

```
λ nix-shell -p cq-editor
error: cadquery-2.0 not supported for interpreter python3.8
(use '--show-trace' to show detailed location information)
```

cadquery itself has no issues being used:

```
λ nix-shell -p python37Packages.cadquery
these paths will be fetched (34.45 MiB download, 324.73 MiB unpacked):
  /nix/store/gc0lw2sz5wc567vslbfz8py2i8shg6g1-python3.7-cadquery-2.0
  /nix/store/hyz7s6274x58hdbzb7slrjdg4knq4l24-pythonocc-core-cadquery-0.18.2
copying path '/nix/store/hyz7s6274x58hdbzb7slrjdg4knq4l24-pythonocc-core-cadquery-0.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gc0lw2sz5wc567vslbfz8py2i8shg6g1-python3.7-cadquery-2.0' from 'https://cache.nixos.org'...

[nix-shell:~/engineering/cadquery-nix]$
```

**To Reproduce**
Steps to reproduce the behavior:
1. Type into the terminal `nix-shell -p cq-editor`

**Expected behavior**
I expected cq-editor to available in the resulting nix-shell.

**Notify maintainers**
@costrouc  @marcus7070

**Metadata**

```
λ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/0gmrcxw1bmbinqi3hszmmy62qiqrvpmy-nix-info
copying path '/nix/store/0gmrcxw1bmbinqi3hszmmy62qiqrvpmy-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 20.09pre228204.467ce5a9f45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91483
