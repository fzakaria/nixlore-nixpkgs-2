From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug - RaySession fails to start
Date: Tue, 25 Apr 2023 22:59:06 +0000
Message-ID: <228223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228223
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The new package for [raysession](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/raysession/default.nix) fails to start due to an error involving Qt. I have reproduced this behavior on two different computers.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add raysession to system configuration
2. Open raysession

Raysession does not open, and produces an error in the terminal.

### The Error

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: IOT instruction (core dumped)  raysession
```

### Additional context
Add any other context about the problem here.

### Notify maintainers

@orivej

### Metadata
Output of `nix-shell -p nix-info --run "nix-info -m"`.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25, NixOS, 23.05 (Stoat), 23.05.20230422.6c43a34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228223
