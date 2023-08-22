From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPv6 temporary addresses erroneously disabled in NixOS containers
Date: Tue, 22 Aug 2023 02:42:27 +0000
Message-ID: <250655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250655
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

IPv6 temporary addresses may be erroneously disabled in a NixOS container. This happens when the sysctl setting `net.ipv6.conf.<interface>.use_tempaddr` is initialized as `0` even though `net.ipv6.conf.default.use_tempaddr` is correctly set according to `networking.tempAddresses`.

### Steps To Reproduce

1. Create a declarative NixOS container with `privateNetwork = true` and an address configured.
2. Ensure the container config does **not** set any keys in `networking.interfaces`.
3. `nixos-container run <container> -- sysctl -a -r use_tempaddr`:
```
net.ipv6.conf.all.use_tempaddr = 0
net.ipv6.conf.default.use_tempaddr = 2
net.ipv6.conf.eth0.use_tempaddr = 0
net.ipv6.conf.lo.use_tempaddr = -1
```
`eth0` should have a value of `2` per the default, but it is `0` instead. IPv6 temporary addresses are not created for `eth0`.

### Expected behavior

Private interfaces created in NixOS containers should respect the `networking.tempAddresses` setting inside the container.

### Additional context

`use_tempaddr` is [set in `network-interfaces.nix`](https://github.com/NixOS/nixpkgs/blob/3e96fd9/nixos/modules/tasks/network-interfaces.nix#L1386) for each key in `networking.interfaces`. So, one workaround is to assign an empty attrset for each interface created inside the container. A patch to that effect:
```patch
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -495,6 +495,11 @@ in
                           boot.isContainer = true;
                           networking.hostName = mkDefault name;
                           networking.useDHCP = false;
+
+                          # Add empty configuration for each interface. Ensures that any modules using
+                          # the attrNames of networking.interfaces set up the interfaces correctly.
+                          networking.interfaces = genAttrs (optional config.privateNetwork "eth0" ++ attrNames config.extraVeths) (_: {});
+
                           assertions = [
                             {
                               assertion =
```
`network-interfaces.nix` also [creates udev rules to set `use_tempaddr`](https://github.com/NixOS/nixpkgs/blob/3e96fd9/nixos/modules/tasks/network-interfaces.nix#L1478-L1500), but udev is disabled in NixOS containers.

The `default` value is set correctly - it's just the virtual interfaces which are overlooked.

### Notify maintainers

@NixOS/systemd @lheckemann

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.20230810.18784aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(majiir): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250655
