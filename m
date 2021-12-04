From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd fails to update BIOS
Date: Sat, 04 Dec 2021 01:40:02 +0000
Message-ID: <148542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148542
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fwupd fails to update BIOS with error:
```
/nix/store/kjlgvswvr2p21xwp9aa47wiba2n78aid-fwupd-1.7.1/libexec/fwupd/efi/fwupdx64.efi cannot be found
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have BIOS update
2. Run `fwupd update`

### Expected behavior
Update happens

### Additional context
Missing configuration and/or documentation. Using uefi package doesn't seems to work:
```
error: attribute 'filesInstalledToEtc' missing

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/hardware/fwupd.nix:29:35:

           28|       mkEtcFile = n: nameValuePair n { source = "${cfg.package}/etc/${n}"; };
           29|     in listToAttrs (map mkEtcFile cfg.package.filesInstalledToEtc);
             |                                   ^
           30|   extraTrustedKeys =
(use '--show-trace' to show detailed location information)
```

### Notify maintainers
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre335103.6daa4a5c045"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
attribute:
module: fwupd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148542
