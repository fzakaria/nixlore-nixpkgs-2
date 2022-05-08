From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard: missing keyfile runtime checks (fixes included)
Date: Sun, 08 May 2022 20:14:38 +0000
Message-ID: <172086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172086
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `networking.wireguard.interfaces.<instance>.privateKeyFile`, the presence of the keyfile can't be verified during evaluation by Nix and its potential absence needs to be handled more gracefully during runtime compared to what is happening currently:
```
systemd[1]: Starting WireGuard Tunnel - s2s...
wireguard-s2s-start[5740]: fopen: No such file or directory
systemd[1]: wireguard-s2s.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: wireguard-s2s.service: Failed with result 'exit-code'.
systemd[1]: Failed to start WireGuard Tunnel - s2s
```
Basically, the shell script invoked by the unit executes `wg set "s2s" private-key "/path/to/missing/file.key" …` without checking its presence.

Furthermore, all configured peers will fail subsequently as well due to improper unit dependencies:
```
systemd[1]: Starting WireGuard Peer - s2s - HL+dhonErwPplavvsM5OGmRJeYesLnNPCnb4HysXihc=...
wireguard-s2s-peer-XSpseFopgb1voFIkUcM2WJAqeeYaFrPjdfNrDkLtXCE--x3d-start[11642]: Error: Device for nexthop is not up.
systemd[1]: wireguard-s2s-peer-XSpseFopgb1voFIkUcM2WJAqeeYaFrPjdfNrDkLtXCE\x3d.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
wireguard-s2s-peer-XSpseFopgb1voFIkUcM2WJAqeeYaFrPjdfNrDkLtXCE--x3d-post-stop[11654]: RTNETLINK answers: No such process
systemd[1]: wireguard-s2s-peer-XSpseFopgb1voFIkUcM2WJAqeeYaFrPjdfNrDkLtXCE\x3d.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: wireguard-s2s-peer-XSpseFopgb1voFIkUcM2WJAqeeYaFrPjdfNrDkLtXCE\x3d.service: Failed with result 'exit-code'.
systemd[1]: Failed to start WireGuard Peer - s2s - HL+dhonErwPplavvsM5OGmRJeYesLnNPCnb4HysXihc=.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure Wireguard:
  ```Nix
  networking.wireguard.interfaces = {
  "s2s" = {
    ips = [ "10.3.5.1/26" ];
    listenPort = 51821;
    privateKeyFile = "/etc/wireguard/s2s/key.private";
    peers = [
      { # Elias Probst/moria
        publicKey = "HL+dhonErwPplavvsM5OGmRJeYesLnNPCnb4HysXihc=";
        allowedIPs = [ "10.3.5.2/32" ];
      }
    ];
  };
};
  ```
2. Rebuild configuration
3. Enjoy the failure

### Expected behavior
The user sees a more clear error message of what the actual problem (missing keyfile) is.

### Screenshots
-

### Additional context
I tested the following solution locally in my `configuration.nix` (needs to be integrated into the wireguard module - ping @nh2 ):
```Nix
# when privateKeyFile is defined, add `ConditionFileNotEmpty=` to main unit
systemd.services."wireguard-s2s".unitConfig.ConditionFileNotEmpty = pkgs.lib.mkIf (config.networking.wireguard.interfaces."s2s".privateKeyFile != null) config.networking.wireguard.interfaces."s2s".privateKeyFile;
# add `BindsTo=` and `After=` to the peer unit
systemd.services."wireguard-s2s-peer-HL\\x2dhonErwPplavvsM5OGmRJeYesLnNPCnb4HysXihc\\x3d".unitConfig = { BindsTo = "wireguard-s2s.service"; After = "wireguard-s2s.service"; };
```
This:
- ensures wireguard only attempts to start when the private key file exists
- tells the user via systemd clearly why it refuses to start
- ensures peer units aren't started as long as the main unit isn't up & runing
- ensures peer units are restarted when the main unit is restarted

### Notify maintainers
@nh2

### Metadata
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre375061.c777cdf5c56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172086
