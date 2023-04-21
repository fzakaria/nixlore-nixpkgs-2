From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot-252 loading initrd renders some systems unbootable with "Error preparing initrd: Bad Buffer Size" (suspected broken EFI implementation)
Date: Fri, 21 Apr 2023 11:44:26 +0000
Message-ID: <227431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227431
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When selecting any boot entry that has separate initrd entry (not linux parameter initrd) boot fails with
`Error preparing initrd: Bad Buffer Size`

https://github.com/systemd/systemd/issues/25911

### Steps To Reproduce
Steps to reproduce the behavior:
1. upgrade to nixos-23.05 with `boot.loader.systemd-boot.enable` on a system with certain kind of EFI.
2. system is unbootable for all generations, for our case EFI edit command does not work either, maybe related

### Expected behavior
System boots

### Notify maintainers

@NixOS/systemd

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05.20230419.645bc49`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/tuxnix/channels/nixpkgs`
```

### Workaround
```
boot.loader.systemd-boot.extraInstallCommands = ''
      extraInstallCommands = ''
        for i in /boot/loader/entries/nixos-generation-*.conf; do
          initrd="$(sed -n '/^initrd / {s/.* //;p}' "$i")"
          sed -i '/^initrd / d; /^options / s|$| initrd='"$initrd|" "$i"
        done
      '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227431
