From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuring airscan (sane) stopped working
Date: Thu, 22 Dec 2022 14:24:20 +0000
Message-ID: <207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207262
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Configuring airscan by writing to `/etc/sane.d/airscan.conf` via `environment.etc` silently does nothing, i. e. the file still has the default content.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Add airscan to sane backends:
```
hardware.sane.extraBackends = [ pkgs.sane-airscan ];
```
2. Configure airscan, e. g. specific devices:
```
etc.environment."sane.d/airscan.conf".text = ''
  [devices]
  Epson@Home = http://192.168.178.55:443/eSCL/, eSCL
'';
```
### Expected behavior
After `nixos-rebuild switch` (or `boot` & reboot, etc) `/etc/sane.d/airscan.conf` should contain
```
[devices]
Epson@Home = http://192.168.178.55:443/eSCL/, eSCL
```
### Additional context

This stopped working when upgrading from 22.05 to 22.11. I suspect the change to the `sane` module in #199667 is the root cause.

### Notify maintainers

I didn't find a `meta.maintainers` entry in the sane module, so excuse me pinging the last few people who touched the module / were involved in the discussion of #199667:

@bjornfor @symphorien

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix run "nixpkgs-unstable#nix-info" -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20221208.7a6a010`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207262
