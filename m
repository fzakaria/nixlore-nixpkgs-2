From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: console-mode defaults to 1 not keep
Date: Mon, 22 May 2023 14:51:11 +0000
Message-ID: <233436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233436
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The documentation for [boot.loader.systemd-boot.consoleMode](https://search.nixos.org/options?channel=22.11&show=boot.loader.systemd-boot.consoleMode) says the default is "keep" but it is "1" unless explicitly set which causes an error message on boot. (The boot succeeds in spite of the error message.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Observe error message on boot "error switching console mode 1: unsupported".
2. Check console-mode in /boot/loader/loader.conf: it is 1, when the documentation says it should be "keep".
3. Ensure boot.loader.systemd-boot.consoleMode isn't being set in /etc/nixos/configuration.nix. It is not.

### Expected behavior
It is expected that the console-mode is "keep" when not explicitly set as the documentation says it should be the default.

Explicitly set boot.loader.systemd-boot.consoleMode = "keep" in /etc/nixos/configuration.nix, rebuild, and reboot. Error message is gone and consoleMode is now set to "keep". For some reason, the default is not being properly applied but explicitly setting the console mode corrects it.

### Notify maintainers
@parthy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.20230426.60c0f76`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233436
