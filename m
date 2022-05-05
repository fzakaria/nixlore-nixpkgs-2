From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to configure SHUTDOWN_TIMEOUT for libvirt-guests service
Date: Thu, 05 May 2022 05:08:29 +0000
Message-ID: <171618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171618
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[5 minutes](https://github.com/libvirt/libvirt/blob/b6bd6eabc0e865578b56244f249a141918fb8070/tools/libvirt-guests.sh.in#L36) is a rather long time to wait for guest VMs to shutdown. I'd like to configure my libvirt to reduce the graceful shutdown wait time but it currently isn't possible.
https://github.com/NixOS/nixpkgs/blob/602292f93d610fd52e7fa61e30e283123cf38a72/pkgs/development/libraries/libvirt/default.nix#L320-L325
https://github.com/NixOS/nixpkgs/blob/602292f93d610fd52e7fa61e30e283123cf38a72/nixos/modules/virtualisation/libvirtd.nix#L356-L357

### Steps To Reproduce
Steps to reproduce the behavior:
1. Wait for libvirt guest to shutdown
2. Takes 5 minutes

### Expected behavior
Ability to shorten the `SHUTDOWN_TIMEOUT` time

### Notify maintainers
@fpletz @globin @lovesegfault

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220426.e10da1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220428_4bb111c`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171618
