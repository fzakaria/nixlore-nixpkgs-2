From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expand support for and document systemd-cryptenroll
Date: Sat, 25 Sep 2021 12:52:28 +0000
Message-ID: <139433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139433
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the issue

The upgrade from systemd 247 to 249 recently landed in nixpkgs-unstable. Version 248 brought support for `systemd-cryptenroll`, which allows for automatica unlocking of LUKS2 volumes with diverse security hardware.

In my specific case, I would like to use a FIDO2 security key as described in Lennart Poettering's [blog post](http://0pointer.net/blog/unlocking-luks2-volumes-with-tpm2-fido2-pkcs11-security-hardware-on-systemd-248.html), which requires an entry in `/etc/crypttab`.

Running `systemd-cryptenroll` correctly configures LUKS slots and tokens, and setting
```nix
environment.etc.crypttab = {
    enable = true;
    text = ''
      cryptroot /dev/sda2 - fido2-device=auto
    '';
  };
```
in my system configuration provides the correct file and appears to integrate with systemd when rebuilding. However I am still asked to provide a password for `/dev/sda2` when rebooting with zero interaction from my security key.

### Expected behavior

Unlocking LUKS at boot by confirming user presence. Ideally this could be managed by a NixOS Module such as [luksroot](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix).

### Additional Context

- I am using a SoloKeys Somu, which supports U2F and FIDO2

- I believe this could be related to https://github.com/NixOS/nixpkgs/issues/31258.

### Notify maintainers

@andir @eelco @flokli @kloenk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.68, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-21.11pre313466.bc06c93905f"`
 - channels(johannes): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cryptsetup
# a list of nixos modules affected by the problem
module: systemd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139433
