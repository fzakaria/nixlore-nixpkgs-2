From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Frescobaldi exits immediately when run
Date: Thu, 15 Dec 2022 00:43:57 +0000
Message-ID: <206166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206166
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Frescobaldi fails to start

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#frescobaldi -c frescobaldi`

### Expected behavior
Frescobaldi starts

### Screenshots
```console
Traceback (most recent call last):
  File "/nix/store/vnwnm9rxr5v6hf428024dav8kcsp436n-frescobaldi-3.1.3/lib/python3.10/site-packages/frescobaldi_app/qpageview/highlight.py", line 209, in paintEvent
    super().paintEvent(ev)  # first paint the contents
  File "/nix/store/vnwnm9rxr5v6hf428024dav8kcsp436n-frescobaldi-3.1.3/lib/python3.10/site-packages/frescobaldi_app/qpageview/shadow.py", line 43, in paintEvent
    rect = ev.rect().adjusted(-width, -width, width / 2, width / 2)
TypeError: adjusted(self, xp1: int, yp1: int, xp2: int, yp2: int): argument 1 has unexpected type 'float'
Aborted (core dumped)
```
### Additional context
This appears to be because frescobaldi <3.2 is [incompatible with python 3.10](https://github.com/frescobaldi/frescobaldi/releases/tag/v3.2); either using python 3.9 or bumping the version of frescobaldi to 3.2 should solve this.

### Notify maintainers
@sepi

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.20221207.5528350`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(aidenn): `""`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206166
