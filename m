From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU Agent module on unstable is broken
Date: Sun, 21 Feb 2021 14:21:31 +0000
Message-ID: <113909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113909
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The QEMU Agent NixOS module cannot work properly as the `statedir` is incorrectly set.

**To Reproduce**
Steps to reproduce the behavior:
1. Run the QEMU Agent NixOS on latest version.
2. See failure of the unit.
3. Also, `nix-shell -p qemu.ga --run "qemu-ga --help"` proves the same thing.

**Expected behavior**
Either, the package does not embed the Nix path in the configuration, either it is passed `-t` to the module.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.16-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixpkgs-21.05pre271547.a964d7094a3"`
 - channels(raito): `"nixpkgs-21.05pre271547.a964d7094a3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute: qemu.ga
module: services.qemuGuest
```

cc @andir @teto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113909
