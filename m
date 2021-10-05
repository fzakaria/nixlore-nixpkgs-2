From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/79] nixos/containers-next-imperative: fix test
Date: Tue, 05 Oct 2021 19:47:05 +0000
Message-ID: <140669.patch.5d8c6e1378b4@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/5d8c6e1378b4ea89b70a13eb096b5a1583907dfe
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Don't use underscores in hostnames, this appears to break
  systemd-resolved now.
* Minor fixes for the test.
---
 nixos/tests/containers-next-imperative.nix | 108 ++++++++++-----------
 1 file changed, 54 insertions(+), 54 deletions(-)

diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
index 70294b9381c6..08a3415a3385 100644
--- a/nixos/tests/containers-next-imperative.nix
+++ b/nixos/tests/containers-next-imperative.nix
@@ -42,7 +42,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         ];
       };
     in {
-      imperative_and_declarative = { pkgs, ... }: {
+      imperativeanddeclarative = { pkgs, ... }: {
         imports = [ base ];
         nixos.containers.instances.bar = {
           config.environment.systemPackages = [ pkgs.hello ];
@@ -53,7 +53,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           foo.hostAddresses = [ "10.100.200.1/24" ];
         };
       };
-      only_imperative = { pkgs, ... }: {
+      onlyimperative = { pkgs, ... }: {
         imports = [ base ];
       };
     };
@@ -72,28 +72,28 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           ''}"
         ))
 
-    only_imperative.wait_for_unit("multi-user.target")
-    imperative_and_declarative.wait_for_unit("multi-user.target")
-    imperative_and_declarative.wait_for_unit("machines.target")
+    onlyimperative.wait_for_unit("multi-user.target")
+    imperativeanddeclarative.wait_for_unit("multi-user.target")
+    imperativeanddeclarative.wait_for_unit("machines.target")
 
     with subtest("Interactions with nixos-nspawn"):
-        only_imperative.succeed("test -z \"$(nixos-nspawn list)\"")
-        create_container(only_imperative)
+        onlyimperative.succeed("test -z \"$(nixos-nspawn list)\"")
+        create_container(onlyimperative)
 
-        only_imperative.succeed("test 1 = \"$(nixos-nspawn list --json | jq 'length')\"")
+        onlyimperative.succeed("test 1 = \"$(nixos-nspawn list --json | jq 'length')\"")
 
-        only_imperative.succeed("test 1 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
+        onlyimperative.succeed("test 1 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
         # `nixos-nspawn` must not throw an error if nothing is specified.
-        only_imperative.succeed("nixos-nspawn")
+        onlyimperative.succeed("nixos-nspawn")
 
-        imperative_and_declarative.succeed("test -z \"$(nixos-nspawn list --imperative)\"")
-        imperative_and_declarative.fail("nixos-nspawn list-generations bar")
-        create_container(imperative_and_declarative)
-        imperative_and_declarative.succeed("test 2 = \"$(nixos-nspawn list --json | jq 'length')\"")
-        imperative_and_declarative.succeed("test 1 = \"$(nixos-nspawn list --imperative --json | jq 'length')\"")
+        imperativeanddeclarative.succeed("test -z \"$(nixos-nspawn list --imperative)\"")
+        imperativeanddeclarative.fail("nixos-nspawn list-generations bar")
+        create_container(imperativeanddeclarative)
+        imperativeanddeclarative.succeed("test 2 = \"$(nixos-nspawn list --json | jq 'length')\"")
+        imperativeanddeclarative.succeed("test 1 = \"$(nixos-nspawn list --imperative --json | jq 'length')\"")
 
     with subtest("Backtraces / error handling"):
-        out = only_imperative.fail(
+        out = onlyimperative.fail(
             "nixos-nspawn --show-trace create bar ${pkgs.writeText "bar.nix" ''
               {
                 config.sharedNix = false;
@@ -106,22 +106,22 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         # expect python backtrace
         assert 'File "/run/current-system/sw/bin/nixos-nspawn"' in out
         # expect nix backtrace
-        assert 'Output from nix-env: error: while evaluating' in out
+        assert 'Output from nix-env:        … while evaluating anonymous lambda' in out
         # expect actual error
         assert "Experimental `sharedNix'-feature isn't supported for imperative containers!" in out
 
         # Broken state will be left around for debugging purposes,
         # but must be cleaned up properly, when removing.
-        only_imperative.fail(
+        onlyimperative.fail(
             "nixos-nspawn --show-trace create bar ${empty}"
         )
-        only_imperative.succeed("nixos-nspawn remove bar")
-        only_imperative.succeed(
+        onlyimperative.succeed("nixos-nspawn remove bar")
+        onlyimperative.succeed(
             "nixos-nspawn create bar ${empty}"
         )
 
     with subtest("Update / Rollback"):
-        out = only_imperative.fail(
+        out = onlyimperative.fail(
             "nixos-nspawn 2>&1 create bar23 ${pkgs.writeText "bar23.nix" ''
               {
                 config.activation.strategy = "dynamic";
@@ -131,8 +131,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         )
 
         assert "`dynamic` is currently not supported!" in out
-        only_imperative.succeed("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
-        out = only_imperative.succeed(
+        onlyimperative.succeed("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+        out = onlyimperative.succeed(
             "nixos-nspawn update 2>&1 foo --reload --config ${pkgs.writeText "foo2.nix" ''
               {
                 config.nixpkgs = "${../..}";
@@ -143,24 +143,24 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
         assert "Reloading container foo" in out
 
-        only_imperative.fail(
+        onlyimperative.fail(
             "systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'"
         )
 
-        only_imperative.succeed("test 2 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
-        only_imperative.succeed("nixos-nspawn rollback foo --reload")
+        onlyimperative.succeed("test 2 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
+        onlyimperative.succeed("nixos-nspawn rollback foo --reload")
 
-        only_imperative.wait_until_succeeds("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+        onlyimperative.succeed("systemd-run -M foo --pty /bin/sh --login -c 'hello'")
 
         # Existing container cannot be re-created
-        only_imperative.fail(
+        onlyimperative.fail(
             "nixos-nspawn create foo ${empty}"
         )
 
     with subtest("Networking"):
         # Container is in the host network-namespace by default, so no own IP.
-        only_imperative.fail("ping -c4 foo")
-        out = only_imperative.succeed(
+        onlyimperative.fail("ping -c4 foo")
+        out = onlyimperative.succeed(
             "nixos-nspawn create foonet ${pkgs.writeText "foo2.nix" ''
               {
                 config.nixpkgs = "${../..}";
@@ -174,20 +174,20 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         assert "Warning: IPv6 SLAAC currently not supported for imperative containers!" in out
 
         # RFC1918 private IP assigned via DHCP
-        only_imperative.wait_until_succeeds("ping -c4 foonet")
+        onlyimperative.wait_until_succeeds("ping -c4 foonet")
 
-        only_imperative.succeed("curl --fail -i >&2 foonet:80")
-        host_ip = only_imperative.succeed("ip --json a s ve-foonet | jq '.[].addr_info|.[]|select(.local|startswith(\"192.168\"))|.local' -r").strip()
-        only_imperative.succeed(f"curl --fail -i >&2 {host_ip}:8080")
+        onlyimperative.succeed("curl --fail -i >&2 foonet:80")
+        host_ip = onlyimperative.succeed("ip --json a s ve-foonet | jq '.[].addr_info|.[]|select(.local|startswith(\"192.168\"))|.local' -r | head -n1").strip()
+        onlyimperative.succeed(f"curl --fail -i >&2 {host_ip}:8080")
 
-        only_imperative.succeed("test -e /etc/systemd/network/20-ve-foonet.network")
+        onlyimperative.succeed("test -e /etc/systemd/network/20-ve-foonet.network")
 
         # Proper cleanup
-        only_imperative.succeed("nixos-nspawn remove foonet")
-        only_imperative.wait_until_fails("ping -c4 foonet")
-        only_imperative.fail("test -e /etc/systemd/network/20-ve-foonet.network")
+        onlyimperative.succeed("nixos-nspawn remove foonet")
+        onlyimperative.wait_until_fails("ping -c4 foonet")
+        onlyimperative.fail("test -e /etc/systemd/network/20-ve-foonet.network")
 
-        imperative_and_declarative.succeed(
+        imperativeanddeclarative.succeed(
             "nixos-nspawn create foozone ${pkgs.writeText "foo2.nix" ''
               {
                 config.nixpkgs = "${../..}";
@@ -198,11 +198,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
             ''}"
         )
 
-        imperative_and_declarative.wait_until_succeeds("ip a s vb-foozone")
-        imperative_and_declarative.fail("ip a s ve-foozone")
+        imperativeanddeclarative.wait_until_succeeds("ip a s vb-foozone")
+        imperativeanddeclarative.fail("ip a s ve-foozone")
 
         # Don't start a container if zone does not exist
-        imperative_and_declarative.fail(
+        imperativeanddeclarative.fail(
             "nixos-nspawn create foozone2 ${pkgs.writeText "foo2.nix" ''
               {
                 config.nixpkgs = "${../..}";
@@ -214,12 +214,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         )
 
     with subtest("Removal"):
-        only_imperative.succeed("nixos-nspawn remove foo")
-        only_imperative.fail("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
-        only_imperative.fail("test -e /etc/systemd/nspawn/foo.nspawn")
+        onlyimperative.succeed("nixos-nspawn remove foo")
+        onlyimperative.fail("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+        onlyimperative.fail("test -e /etc/systemd/nspawn/foo.nspawn")
 
     with subtest("Static networking"):
-        only_imperative.succeed(
+        onlyimperative.succeed(
             "nixos-nspawn create foonet2 ${pkgs.writeText "foonet2.nix" ''
               {
                 config.nixpkgs = "${../..}";
@@ -233,16 +233,16 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
             ''}"
         )
 
-        only_imperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
-        only_imperative.succeed("machinectl status foonet2 | grep 10.42.42.2")
+        onlyimperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
+        onlyimperative.succeed("machinectl status foonet2 | grep 10.42.42.2")
 
     with subtest("Reboot via machinectl(1)"):
-        only_imperative.succeed("machinectl poweroff foonet2")
-        only_imperative.wait_until_fails("ping >&2 -c4 10.42.42.2")
-        only_imperative.succeed("machinectl start foonet2")
-        only_imperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
+        onlyimperative.succeed("machinectl poweroff foonet2")
+        onlyimperative.wait_until_fails("ping >&2 -c4 10.42.42.2")
+        onlyimperative.succeed("machinectl start foonet2")
+        onlyimperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
 
-    only_imperative.shutdown()
-    imperative_and_declarative.shutdown()
+    onlyimperative.shutdown()
+    imperativeanddeclarative.shutdown()
   '';
 })
