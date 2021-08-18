From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luks: automatic tpm unlocking
Date: Wed, 18 Aug 2021 00:28:45 +0000
Message-ID: <134577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134577
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is an attempt to implement TPM unlocking for LUKS volumes.

The method is based on this guide: https://threat.tevora.com/secure-boot-tpm-2/

Set it up by generating a keyfile, registering it in a LUKS keyslot, and storing it in the TPM sealed with your selected PCRs:
```sh
dd if=/dev/urandom of=secret.bin bs=1 count=32

cryptsetup luksAddKey /dev/my-disk secret.bin #or cryptsetup luksFormat /dev/my-disk --key-file secret.bin

tpm2_pcrread sha256:0,2,3,7 -o pcrs.bin
tpm2_createpolicy --policy-pcr -l sha256:0,2,3,7 --pcr pcrs.bin --policy policy.digest
tpm2_createprimary -g sha256 -G rsa --key-context primary.context
tpm2_create -g sha256 --public obj.pub --private obj.priv --parent-context primary.context --policy policy.digest -i secret.bin
tpm2_load --parent-context primary.context --public obj.pub --private obj.priv --key-context load.context
tpm2_evictcontrol --object-context load.context 
# This will output a handle such as "0x81000000", which points to where our keyfile is saved in the TPM's non-volatile memory.
# Don't forget to delete secret.bin.
```
Then, specify the handle and PCRs in your system configuration:
```nix
{
  boot.initrd.luks.devices.root = {
    device = "/dev/my-disk";
    tpm2KeyFile = {
      authString = "pcr:sha256:0,2,3,7";
      persistentObject = "0x81000000";
    };
  };
}
```
Once the system is rebuilt, it should unseal the volume without any intervention if the PCR values check out, or fall back to a password prompt.

I also have a version that supports transient keyfiles (stored on a disk but encrypted by the TPM) https://github.com/cwyc/nixpkgs/commits/tpmluks, but it's not working.

It's not a very elegant solution. Ideally, it should use systemd-cryptsetup, which can handle TPM unlocking without directly messing around with tpm commands, as well as replace the existing GPG, FIDO2, and Yubikey code. But it doesn't have a standalone executable.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module __should do__
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134577
base-commit: abeef13d12fbc2eecc75c1138bdcc0b9ad22b32d
