From: "EvgenyNerush" <EvgenyNerush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.networkmanager_strongswan does not work with NetworkManager properly
Date: Tue, 09 Aug 2022 08:20:04 +0000
Message-ID: <185761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185761
X-GitHub-Login: EvgenyNerush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
With `networkmanager_strongswan` IPsec/IKEv2 VPN can be added in Gnome's user interface, but connection to VPN with NetworkManager is missing. 

### Steps To Reproduce
1. Install networkmanager_strongswan: add the following lines to `/etc/nixos/configuration.nix`:
```console
networking.networkmanager = {
  enable = true;
  plugins = [ pkgs.networkmanager_strongswan ];
};
```
then run `nixos-rebuild switch`.
2. Configure VPN with `Settings -> Network -> VPN -> + -> IPsec/IKEv2 (strongswan)` (I try [FuckRKN1](https://github.com/nezavisimost/FuckRKN1)).
3. Try to connect (slide bar to "on" position), but with no result (VPN is off).

### Expected behavior
VPN on

### Error
`journalctl -u NetworkManager` shows the following error message:

```console
charon-nm[1715]: Failed to initialize a plugin instance: Connection ":1.81" is not allowed to own the service "org.freedesktop.NetworkManager.strongswan" due to security policies in the configuration file
charon-nm[1715]: 00[CFG] DBUS binding failed
charon-nm[1715]: 00[LIB] feature CUSTOM:NetworkManager backend in critical plugin 'nm-backend' failed to load
charon-nm[1715]: 00[LIB] failed to load 1 critical plugin feature
charon-nm[1715]: 00[DMN] initialization failed - aborting charon-nm
```

### System
`nixos-version`: 22.05.2199.478f3cbc844 (Quokka)
`nix-env --version`: 2.8.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185761
