From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluation-time checking of systemd units
Date: Mon, 03 Jan 2022 18:44:46 +0000
Message-ID: <153369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153369
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ticket describes a way how we can make writing systemd dependencies much safer, but I need help with making its implementation better.

---

In my deployments we have many NixOS modules with systemd units that depend on each other.

When expressing dependencies, It is easy to make mistakes that are only noticed at runtime, e.g. in
```nix
after = [ "nginx.service" ];
```
you may forget to enable the nginx module, or make a typo, or have a new NixOS release rename the service so things will break in production.

I have written an evaluation-time check like this:
```nix
after = [ (ensureUnitExists config "nginx.service") ];
```
that will complain if that unit does not exist on the machine.

It is implemented like this:
```nix
  # Asserts that a systemd unit (like `nginx.service`) exists; then retuns it.
  ensureUnitExists = config: unitName:
    if builtins.hasAttr unitName config.systemd.units
      then unitName
      else abort "Unit named '${unitName}' does not exist on host '${config.networking.hostName}'";
```
To do that, I had to modify nixpkgs like this:
```diff
niklas@ares ~/src/benaco-review/nix-channel/nixpkgs (git)-[remotes/origin/benaco-nixos-21.11] % git --no-pager show 724ff860e9a2477202efe2c6f7fb8a0d7f5545f8
commit 724ff860e9a2477202efe2c6f7fb8a0d7f5545f8
Author: Niklas Hambüchen <mail@nh2.me>
Date:   Thu Nov 4 02:19:59 2021 +0000

    nixos/systemd: Add `unitName` attribute.
    
    Allows writing expressions like:
    
        systemd.services.nginx.after = [ "${config.systemd.services.redis.unitName}.service" ];
    
    which fail loudly at evaluation time when a unit name is mis-spelled
    or not declared for other reasons.

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 4154389b2ce..f586215aec8 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -96,6 +96,14 @@ in rec {
 
   commonUnitOptions = sharedOptions // {
 
+    unitName = mkOption {
+      type = types.str;
+      default = config._module.args.name;
+      description = ''
+        Name of the unit, without suffix like ".service"
+      '';
+    };
+
     description = mkOption {
       default = "";
       type = types.str;
```
It works, but the `config._module.args.name` magic has one drawback:

It generates NixOS manual/options rebuilds, which take long.

Is there a better way we can do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153369
