From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.03 -> 20.09: Unexpected change in behaviour of wpa_supplicant
Date: Mon, 02 Nov 2020 09:20:23 +0000
Message-ID: <102457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102457
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was using a manually created wpa_supplicant config (placed at `/etc/wpa_supplicant.conf`) containing all my wireless networks on NixOS 20.03 combined with the following block in my `configuration.nix`:
```nix
    wireless = {
      enable = true;
      interfaces = [ "wlp3s0"];
      userControlled.enable = true;
      userControlled.group = "wheel";
    };
```
NixOS started the wpa supplicant and everything worked as expected.
After updating to 20.09 NixOS is generating its own config file for wpa_supplicant which is mostly empty (only contains `ctrl_interface` and `update_config`) resulting in no wifi connectivity.

**To Reproduce**
Steps to reproduce the behavior:
* Be on NixOS 20.03
* Use config snippet from section above
* Add `nixos` channel pointing to the URL for 20.09 channel
* do a `nixos-rebuild boot --upgrade`
* reboot
* Notice no more wifi

**Expected behavior**
I expected that the wpa supplicant uses the existing `/etc/wpa_supplicant.conf` as it did on 20.03 or a warning that the behaviour changed.

**Notify maintainers**

@bobismijnnaam ( https://github.com/NixOS/nixpkgs/commit/71ea6a9a41f1340e6821812f8b7e331072dbd020 )

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1500.edb26126d98, nixos-unstable-small-21.03pre248327.278d8641c8d, nixosunstable-21.03pre248062.5265d49a36b"`
 - channels(<MY-USERNAME>): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: networking.wireless
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102457
