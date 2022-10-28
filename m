From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: fix multi-node test
Date: Fri, 28 Oct 2022 17:23:27 +0000
Message-ID: <198316.patch.26a1bc4a49d8@nixpkgs.nixlore.dev>
In-Reply-To: <198316@nixpkgs.nixlore.dev>
References: <198316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198316/commits/26a1bc4a49d8673872585f1a4b298a23e7f9c5e6
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/multi-node.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
index 2a3aa22b96bf..7d301bfcdbab 100644
--- a/nixos/tests/k3s/multi-node.nix
+++ b/nixos/tests/k3s/multi-node.nix
@@ -112,7 +112,7 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
           enable = true;
           role = "agent";
           serverAddr = "https://192.168.1.3:6443";
-          extraFlags = lib.toString [
+          extraFlags = builtins.toString [
             "--pause-image" "test.local/pause:local"
             "--node-ip" "192.168.1.2"
           ];
@@ -142,11 +142,9 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
       server.wait_until_succeeds("k3s kubectl get node agent")
 
       for m in machines:
-      '' # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"
-      + lib.optionalString (!pkgs.stdenv.isAarch64) ''m.succeed("k3s check-config")'' + ''
-          m.succeed(
-              "${pauseImage} | k3s ctr image import -"
-          )
+          ${ # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"
+             lib.optionalString (!pkgs.stdenv.isAarch64) "m.succeed(\"k3s check-config\")" }
+          m.succeed("${pauseImage} | k3s ctr image import -")
 
       server.succeed("k3s kubectl cluster-info")
       # Also wait for our service account to show up; it takes a sec
