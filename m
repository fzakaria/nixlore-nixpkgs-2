From: "Lurux" <Lurux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spyder crash: ModuleNotFoundError: No module named 'zmq'
Date: Sat, 10 Dec 2022 16:09:25 +0000
Message-ID: <205497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205497
X-GitHub-Login: Lurux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tried installing Spyder with `nix-env -iA nixpkgs.spyder`, but the following error shows up when trying to launch it:
```
Traceback (most recent call last):
  File "/nix/store/7wp2ylazliy5w2naqird53m23qq81ixv-python3.10-spyder-5.4.0/bin/..spyder-wrapped-wrapped", line 6, in <module>
    from spyder.app.start import main
  File "/nix/store/7wp2ylazliy5w2naqird53m23qq81ixv-python3.10-spyder-5.4.0/lib/python3.10/site-packages/spyder/app/start.py", line 42, in <module>
    import zmq
ModuleNotFoundError: No module named 'zmq'
```
### Environnement

Installed Nix in multi-user mode on Linux Mint 21 (Ubuntu 22.04) using [these instructions](https://nixos.org/download.html)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Nix
2.  `nix-env -iA nixpkgs.spyder`
3. Launch Spyder (in terminal)

### Expected behavior
Hopefully I didn't misunderstand something here, but I would expect Spyder to launch normally.

### Additional context
I tried installing pyzmq manually with `nix-env -iA nixpkgs.python310Packages.pyzmq`, but the same error still shows up.

### Notify maintainers
@gebner

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-56-generic, Linux Mint, 21 (Vanessa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205497
