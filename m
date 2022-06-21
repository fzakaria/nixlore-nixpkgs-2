From: "pgarrison" <pgarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: physlock doesn't work with suspend-then-hibernate
Date: Tue, 21 Jun 2022 19:52:43 +0000
Message-ID: <178478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178478
X-GitHub-Login: pgarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the source code in the physlock module, it should activate on suspend (enabled by default) or on hibernation (also enabled by default) or suspend-then-hibernate if either suspend or hibernate are active.

[nixpkgs/nixos/modules/services/security/physlock.nix](https://github.com/NixOS/nixpkgs/blob/6bda3341faccbf5f6c30dbcdda0c4d435c755060/nixos/modules/services/security/physlock.nix#L113-L115)

However, physlock does not trigger on suspend-then-hibernate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `services.physlock.enable = true;` to config
2. add `services.logind.lidSwitch = "suspend-then-hibernate";` to config
3.  run `systemd suspend-then-hibernate`, or close the laptop lid
4. Wake the computer, and you will be greeted with an open session

### Expected behavior
Physlock would trigger and lock the session, like the module declares. (I really don't know why it doesn't)

### Additional context
This was originally filed as #163377 but was closed since it couldn't be reproduced. Now @magnetophon and I can both reproduce the issue, so I'm reopening here

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.11 (Raccoon), 22.11.20220618.e0a4226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178478
