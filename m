From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot: sbsign warns about gaps in the section table and Secure Boot fails
Date: Mon, 06 Jun 2022 17:40:14 +0000
Message-ID: <176584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176584
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The systemd-boot image built in nixpkgs has gaps in the section table. This leads to signature verification failure with some UEFI Secure Boot implementations (e.g. Dell XPS 13 9310)

### Steps To Reproduce

Using NixOS 22.05 @ d9794b04bffb468b886c553557489977ae5f4c65
```console
$ sbsign --key db.key --cert db.crt --output /tmp/systemd-bootx64.efi "$(nix eval --raw nixpkgs#systemd.outPath)/lib/systemd/boot/efi/systemd-bootx64.efi"
warning: gap in section table:
    .reloc  : 0x00012ef0 - 0x000132f0,
    .data   : 0x00013100 - 0x00018900,
gaps in the section table may result in different checksums
warning: data remaining[107760 vs 123032]: gaps between PE/COFF sections?
Signing Unsigned original image
```
### Expected behavior

Using some old version from NixOS 21.11 that I still have in the store:
```console
$ sbsign --key db.key --cert db.crt --output /tmp/systemd-bootx64.efi /nix/store/w4my56mxgknxk5m0vilgizi37iyibmvb-systemd-249.7/lib/systemd/boot/efi/systemd-bootx64.efi
warning: data remaining[84992 vs 96038]: gaps between PE/COFF sections?
warning: data remaining[84992 vs 96040]: gaps between PE/COFF sections?
Signing Unsigned original image
```
### Screenshots

N/A

### Additional context

Allegedly something like this was fixed in systemd upstream and the commit is present in v250.4 but for some reason it still appears and Secure Boot fails.
https://github.com/systemd/systemd/issues/21956
https://github.com/systemd/systemd/pull/21960
https://github.com/systemd/systemd-stable/commit/2c99c399363830bb3360f1b68817dc9ffc921de4

### Notify maintainers

@NixOS/systemd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.11, NixOS, 22.05 (Quokka), 22.05.20220604.d9794b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176584
