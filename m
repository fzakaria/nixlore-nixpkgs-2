From: "cultpony" <cultpony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [restic] Allow backup without prune/check
Date: Wed, 15 Feb 2023 08:47:51 +0000
Message-ID: <216457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216457
X-GitHub-Login: cultpony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The automatic restic backup service runs a prune after every backup.

For my use case, I'm having multiple machines backup into an Append-Only repository, there is no need for them to prune, the prune runs elsewhere. Many of the machines don't even have the RAM to run prune reliably without going into an OOM state or the machine hangs entirely due to the CPU demand and having run out of CPU quota.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Setup services.restic.backups.<name> to backup to an append-only repo
2. Prune will run, possibly OOM the machine

### Expected behavior

I would love an option that turns off both the check and the prune running on the repository to reduce unneeded traffic from my nix machines.

### Notify maintainers

@dotlambda
@mbrgm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05pre446447.1b1f50645af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216457
