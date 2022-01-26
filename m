From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python39Packages.fakeredis` is currently broken
Date: Wed, 26 Jan 2022 05:30:40 +0000
Message-ID: <156815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156815
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As of 4d922730369d1c468cc4ef5b2fc30fd4200530e0, the build of `python39Packages.fakeredis` is broken. This is currently breaking the build of other packages including
* `python3Packages.wandb`
* `python3Packages.sentry-sdk`
* `cura`
* `moz-phab`
* `octoprint`
* `gns3-server`
* `gns3-gui`
* `tribler`
* `python3Packages.django-rq`
* `alerta-server`
* `moodle-dl`
and certainly many others...

~I suspect this was triggered by https://github.com/NixOS/nixpkgs/pull/140482, #131015, or one of the redis upgrades.~ I believe this was triggered by #152550.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout nixpkgs at 4d922730369d1c468cc4ef5b2fc30fd4200530e0
2. `nix-build -A python39Packages.fakeredis`
3. Observe failure
```
...
ERROR: Could not find a version that satisfies the requirement redis<4.1.0 (from fakeredis) (from versions: none)
ERROR: No matching distribution found for redis<4.1.0
```
### Expected behavior
The build to succeed.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@fabaff @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335376.610d4ea2750, nix-ld"`
 - channels(skainswo): `"home-manager, nixpkgs-unstable-22.05pre343295.adf7f03d3bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156815
