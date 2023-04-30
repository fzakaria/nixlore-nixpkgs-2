From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corrupted /var/lib/nixos/gid-map preventing configuration switch
Date: Sun, 30 Apr 2023 22:43:21 +0000
Message-ID: <229194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229194
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've just witness a system that could not activate any configuration due to:

```
Apr 30 22:38:55 b-gw-us-east-1 npcnix-start[25485]: malformed JSON string, neither array, object, number, string or atom, at character offset 0 (before "\x{0}\x{0}\x{0}\x{0}...") at /nix/store/snb4523ghvw9917q15j401fz26d5plh3-update-users-groups.pl line 13
```

Deleting `/var/lib/nixos/gid-map` seems to fix it.

### Steps To Reproduce

I don't know. I think something ran out of space / restarted during `nixos-rebuild switch --flake ...`

### Expected behavior

Either this file should be written atomically (write to tmp, fsync, mv) or some other mechanism used to prevent corruption requiring manual intervention.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.20230424.f536431`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229194
