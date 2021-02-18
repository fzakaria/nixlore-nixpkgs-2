From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad 2021.1 cannot connect to server
Date: Thu, 18 Feb 2021 12:30:59 +0000
Message-ID: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After upgrading mullvad to 2021.1 it can't connect to the servers properly.

**To Reproduce**
Configure mullvad service:
```
  networking.wireguard.enable = true; # also doesn't work with this disabled
  services.mullvad-vpn.enable = true;
```
Run `mullvad-vpn` GUI and try to connect to a WireGuard or OpenVPN server.
For WireGuard it'll get stuck in the connecting state.
For OpenVPN it will show that it's connected in the GUI, but there's no actual internet connection.

**Expected behavior**
The connection should be established successfully.

**Notify maintainers**
@Br1ght0ne @ymarkus @xfix

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.11, NixOS, 21.05.20210217.6b1057b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre246062.420f89ceb26"`
 - channels(felschr): `"nixpkgs-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mullvad-vpn
# a list of nixos modules affected by the problem
module: services.mullvad-vpn
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113589
