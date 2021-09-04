From: "addy419" <addy419@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qtile stops when it receives a restart signal
Date: Sat, 04 Sep 2021 17:23:03 +0000
Message-ID: <136709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136709
X-GitHub-Login: addy419
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the latest qtile (0.18.0) from nixos-unstable, after running lazy.restart or qtile cmd-obj -o cmd -f restart, qtile shuts down. I'm not sure if it's a crash because nothing is mentioned in the logs.
### Steps To Reproduce
### Expected behavior
 I have described and discussed the issue in detail here https://github.com/qtile/qtile/issues/2752 and https://github.com/nix-community/home-manager/issues/2312

### Additional context
It's possibly due to the removed patch https://github.com/NixOS/nixpkgs/blob/ebc72941f0d47625a03bac63f4b0ae55a356a849/pkgs/applications/window-managers/qtile/0003-Restart-executable.patch. In libqtile/core/lifecycle.py, the sys.executable most likely does not point to the actual qtile path.

### Notify maintainers
@jonringer 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.05.20210811.927ce1a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136709
