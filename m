From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cdemu: missing Dbus service (regression)
Date: Tue, 11 Jan 2022 17:26:37 +0000
Message-ID: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is no Dbus service file in the derivation outputs. This prevents `cdemu-daemon` from starting on demand. It works if it was started manually beforehand.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `cdemu status`

### Expected behavior
There should be a message about device slot 0 not loaded. But instead there is an error: `ERROR: Failed to acquire daemon interface version (this most likely means your daemon is out-of-date): g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name net.sf.cdemu.CDEmuDaemon was not provided by any .service files (2)`

### Additional context
This is a regression from at least NixOS 20.09 where this file was present. Apparently some `nixpkgs` defaults were changed since then.

### Notify maintainers
@bendlas

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154613
