From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GSConnect requires manual iptables configuration to work
Date: Mon, 15 Mar 2021 08:56:54 +0000
Message-ID: <116388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116388
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On NixOS after installing GSConnect Gnome extension it won't discover Android devices on the network untill ports 1714 - 1764 are open. Perhaps it would be possible to open those ports automatically when the extension is installed?

**To Reproduce**

Steps to reproduce the behavior:

1. Install the extension by adding the following to `/etc/nixos/configuration.nix`:

   ```nix
   environment.systemPackages = with pkgs; [
     # ...
     gnomeExtensions.gsconnect
   ]
   ```
2. Run `nixos-rebuild switch` and reboot.
3. Open connect Android device to the same WiFI network as the computer
4. Open KDEConnect on the device and set it to pairing.
5. Open GSConnect on NixOS. The devices won't see each other.
6. Open the ports in the firewall configuration:

   ```nix
   networking.firewall.allowedTCPPortRanges = [
     # KDE Connect
     { from = 1714; to = 1764; }
   ];
   networking.firewall.allowedUDPPortRanges = [
     # KDE Connect
     { from = 1714; to = 1764; }
   ];
   ```

7. Try connecting again. It works.

**Expected behavior**

Devices should just connect without step 6 above.

**Screenshots**

![image](https://user-images.githubusercontent.com/1684495/111127341-04e8d380-8574-11eb-8e9d-5b2cd7043e87.png)

**Additional context**

This issue by @doronbehar led me to discover the workaround: https://github.com/GSConnect/gnome-shell-extension-gsconnect/issues/901

**Notify maintainers**

@etu 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 20.09.3341.df8e3bd1109 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-20.09.3341.df8e3bd1109"`
 - channels(tad): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/tad/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

_edit: imperatively opening ports with `iptables` seems to have broken my system. After reboot it wouldn't start the network service._

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116388
