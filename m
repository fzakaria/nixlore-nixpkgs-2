From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Fri, 24 Sep 2021 23:55:11 +0000
Message-ID: <138978.c926974123@nixpkgs.nixlore.dev>
In-Reply-To: <138978@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#issuecomment-926974123
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build nixos/tests/ipv6.nix
error: Cannot create machines out of (client-defaults, client-global-setting, client-interface-setting)!
       All machines are referenced as python variables in the testing framework which will break the
       script when special characters are used.

       This is an IMPLEMENTATION ERROR and needs to be fixed. Meanwhile,
       please stick to alphanumeric chars and underscores as separation.
```

```diff
diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
index 75faa6f6020..824ee9ee83e 100644
--- a/nixos/tests/ipv6.nix
+++ b/nixos/tests/ipv6.nix
@@ -15,7 +15,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
 
       # This client should use privacy extensions fully, having a
       # completely-default network configuration.
-      client_defaults.networking.interfaces = lib.mkForce {};
+      client-defaults.networking.interfaces = lib.mkForce {};
 
       # Both of these clients should obtain temporary addresses, but
       # not use them as the default source IP. We thus run the same
@@ -23,12 +23,12 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
       # behaviour is different.
 
       # Here, by using an altered default value for the global setting...
-      client_global_setting = {
+      client-global-setting = {
         networking.interfaces = lib.mkForce {};
         networking.tempAddresses = "enabled";
       };
       # and here, by setting this on the interface explicitly.
-      client_interface_setting = {
+      client-interface-setting = {
         networking.tempAddresses = "disabled";
         networking.interfaces = lib.mkForce {
           eth1.tempAddress = "enabled";
@@ -62,7 +62,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
       # Start the router first so that it respond to router solicitations.
       router.wait_for_unit("radvd")
 
-      clients = [client_defaults, client_global_setting, client_interface_setting]
+      clients = [client-defaults, client-global-setting, client-interface-setting]
 
       start_all()
 
@@ -89,8 +89,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
 
 
       with subtest("Loopback address can be pinged"):
-          client_defaults.succeed("ping -c 1 ::1 >&2")
-          client_defaults.fail("ping -c 1 2001:db8:: >&2")
+          client-defaults.succeed("ping -c 1 ::1 >&2")
+          client-defaults.fail("ping -c 1 2001:db8:: >&2")
 
       with subtest("Local link addresses can be obtained and pinged"):
           for client in clients:
```
