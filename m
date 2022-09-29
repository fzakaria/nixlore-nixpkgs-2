From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor on aarch64 is built without libseccomp (just for tracking; waiting for upstream sandbox fix)
Date: Thu, 29 Sep 2022 14:01:12 +0000
Message-ID: <193526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193526
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
L: Running Tor with sandbox enabled will make it emit the message `[warn] This version of Tor was built without support for sandboxing. To build with support for sandboxing on Linux, you must have libseccomp and its necessary header files (e.g. seccomp.h).`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put this in `configuration.nix`:
```nix
{
  services.tor = {
    enable = true;
    settings.Sandbox = true;
  };
}
```
2. `nixos-rebuild switch`
3. `journalctl -u tor.service`

### Expected behavior
Tor shouldn't complain about missing libseccomp, and the sandbox setting should make it sandbox itself.

### Additional context
AIUI, seccomp does syscall filtering, so it might be possible to reproduce similar functionality with systemd's per-unit syscall filter, but uh, Tor's own sandbox would be more appropriate, as it would have a filter that's customized to Tor's needs specifically, and also work when calling manually (especially relevant on non-NixOS platforms), or with custom systemd units.

### Notify maintainers
@thoughtpolice @joachifm @prusnak 

### Metadata
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.67-hardened1, NixOS, 22.11 (Raccoon), 22.11pre411613.7e52b35fe98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193526
