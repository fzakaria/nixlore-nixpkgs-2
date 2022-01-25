From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setting isoImage.grubTheme to null no longer works
Date: Tue, 25 Jan 2022 19:34:11 +0000
Message-ID: <156753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156753
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you set isoImage.grubTheme to null, it fails to build an ISO.

### Steps To Reproduce
create a basic configuration.nix for an installer with isoImage.grubTheme set to null
```
error: cannot coerce null to a string

       at /nix/store/ha4ld6wd29q1igjmhjdvkvbxpxxxxbxf-source/nixos/modules/installer/cd-dvd/iso-image.nix:255:5:

          254|     strictDeps = true;
          255|   } ''
             |     ^
          256|     mkdir -p $out/EFI/boot/

       … while evaluating the attribute 'buildCommand' of the derivation 'efi-directory'

```
### Expected behavior
Builds image not using theme and embedding spashImage specifried

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156753
