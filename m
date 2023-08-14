From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire 0.3.77 (upstream) pavucontrol and plasma-pa device duplication
Date: Mon, 14 Aug 2023 19:30:31 +0000
Message-ID: <249179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249179
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This issue is intended to track the upstream issue.

When a system resumes from a suspend state, or profile switch, audio devices will duplicate.

Regression has been identified in 0.3.77

https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/820ca90705ae78124958f1b96de3bdc7889c2d1e
fixes the issue on arch (have not tested in nixos)

### Steps To Reproduce
Steps to reproduce the behavior:
1. resume from session suspend or switch profile

### Expected behavior
Devices should appear once

### Additional context
https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/3414

Temp fix for users:
`systemctl --user restart plasma-plasmashell.service`

### Notify maintainers
@Kranzes
@K900

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.9, NixOS, 23.11 (Tapir), 23.11pre513713.100a1550b0e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos, nixos-23.05-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249179
