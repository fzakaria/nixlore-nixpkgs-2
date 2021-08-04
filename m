From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium's crashpad-handler returns `--database is required` if `XDG_CONFIG_HOME` is not writable
Date: Wed, 04 Aug 2021 20:42:39 +0000
Message-ID: <132702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132702
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Chromium's crashpad gives a weird error-message if `XDG_CONFIG_HOME` is not writable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `env XDG_CONFIG_HOME=/dev/null chromium`:
```
crashpad_handler: --database is required
Try 'crashpad_handler --help' for more information.
```

### Expected behavior
I'm not entirely sure, but one of two things:
* chromium working fine with `XDG_CONFIG_HOME` not being writable.
* a better error-message.

### Additional context
```
$ chromium --version
Chromium 92.0.4515.107
```

I originally encountered this with `captive-browser` (https://github.com/NixOS/nixpkgs/pull/132338)

Please note that I couldn't reproduce this with `Chromium 92.0.4515.131` installed via [Snap](https://snapcraft.io/chromium) on Ubuntu 20.04, so I decided to file a bug here, first :) 

### Notify maintainers
@thefloweringash @primeos 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.6, NixOS, 21.05.20210801.bdd6432 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(ma27): `""`
 - nixpkgs: `/nix/store/n5m47lqvfb7amfffpnc1bmkyr1kd03f1-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: chromium
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132702
