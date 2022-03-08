From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: physlock doesn't work with suspend-then-hibernate
Date: Tue, 08 Mar 2022 20:57:42 +0000
Message-ID: <163377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163377
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the source code in the physlock module, it should activate on suspend (enabled by default) or on hibernation (also enabled by default) or suspend-then-hibernate if either suspend or hibernate are active.

https://github.com/NixOS/nixpkgs/blob/6bda3341faccbf5f6c30dbcdda0c4d435c755060/nixos/modules/services/security/physlock.nix#L113-L115

However, physlock does not trigger on suspend-then-hibernate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `services.physlock.enable = true;` to config
2. add `services.logind.lidSwitch = "suspend-then-hibernate";` to config
3. run `systemd suspend-then-hibernate`, or close the laptop lid
4. Wake the computer, and you will be greeted with an open session

### Expected behavior
Physlock would trigger and lock the session, like the module declares. (I really don't know why it doesn't)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163377
