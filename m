From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apptainer is missing the /var/lib/apptainer/mnt/session directory
Date: Mon, 21 Aug 2023 17:27:52 +0000
Message-ID: <250581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250581
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `apptainer` derivation is missing the `/var/lib/apptainer/mnt/session` directory to work properly.

### Steps To Reproduce
Steps to reproduce the behavior:
```
❯ nix-shell -p apptainer --run 'apptainer run docker://alpine echo Hi'
INFO:    Using cached SIF image
FATAL:   container creation failed: failed to resolve session directory /var/lib/apptainer/mnt/session: lstat /var/lib/apptainer: no such file or directory
```
### Expected behavior
A clear and concise description of what you expected to happen.

`Hi` is output without error.

### Screenshots

### Additional context

This can be fixed by creating the `/var/lib/apptainer/mnt/session` directory manually (`sudo mkdir -p /var/lib/apptainer/mnt/session`). I guess this could be added to the derivation. 🤷

### Notify maintainers

@jbedo @ShamrockLee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.2403.d57e8c535d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250581
