From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/podman: refactor tests
Date: Mon, 13 Dec 2021 02:59:18 +0000
Message-ID: <150498.patch.3e340f2b2f68@nixpkgs.nixlore.dev>
In-Reply-To: <150498@nixpkgs.nixlore.dev>
References: <150498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150498/commits/3e340f2b2f68759f7f9d5768b4a500feb0061ddd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves all of the `podman` tests under `nixosTests.podman` so they are all checked by default while still allowing them to be run separately.
---
 nixos/tests/all-tests.nix                                  | 4 +---
 nixos/tests/podman/base.nix                                | 7 +++++++
 .../networking/cluster/dnsname-cni/default.nix             | 2 +-
 pkgs/applications/virtualization/podman/default.nix        | 5 -----
 pkgs/tools/networking/ghostunnel/default.nix               | 2 +-
 5 files changed, 10 insertions(+), 10 deletions(-)
 create mode 100644 nixos/tests/podman/base.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 06305460c6ac..51a4a22d12f2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -369,9 +369,7 @@ in
   plikd = handleTest ./plikd.nix {};
   plotinus = handleTest ./plotinus.nix {};
   podgrab = handleTest ./podgrab.nix {};
-  podman = handleTestOn ["x86_64-linux"] ./podman/default.nix {};
-  podman-dnsname = handleTestOn ["x86_64-linux"] ./podman/dnsname.nix {};
-  podman-tls-ghostunnel = handleTestOn ["x86_64-linux"] ./podman/tls-ghostunnel.nix {};
+  podman = handleTestOn ["x86_64-linux"] ./podman/base.nix {};
   pomerium = handleTestOn ["x86_64-linux"] ./pomerium.nix {};
   postfix = handleTest ./postfix.nix {};
   postfix-raise-smtpd-tls-security-level = handleTest ./postfix-raise-smtpd-tls-security-level.nix {};
diff --git a/nixos/tests/podman/base.nix b/nixos/tests/podman/base.nix
new file mode 100644
index 000000000000..1bcac3b83481
--- /dev/null
+++ b/nixos/tests/podman/base.nix
@@ -0,0 +1,7 @@
+{ system ? builtins.currentSystem, pkgs ? import ../../.. { inherit system; } }:
+
+pkgs.lib.recurseIntoAttrs {
+  default = import ./default.nix { inherit system pkgs; };
+  dnsname = import ./dnsname.nix { inherit system pkgs; };
+  tls-ghostunnel = import ./tls-ghostunnel.nix { inherit system pkgs; };
+}
diff --git a/pkgs/applications/networking/cluster/dnsname-cni/default.nix b/pkgs/applications/networking/cluster/dnsname-cni/default.nix
index a0bc37f2cdb8..1b6ee07d56b9 100644
--- a/pkgs/applications/networking/cluster/dnsname-cni/default.nix
+++ b/pkgs/applications/networking/cluster/dnsname-cni/default.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
   doCheck = false; # NOTE: requires root privileges
 
   passthru.tests = {
-    inherit (nixosTests) podman-dnsname;
+    inherit (nixosTests.podman) dnsname;
   };
 
   meta = with lib; {
diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 0dad4d9123dc..ad881300a790 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -77,11 +77,6 @@ buildGoModule rec {
 
   passthru.tests = {
     inherit (nixosTests) podman;
-    # related modules
-    inherit (nixosTests)
-      podman-tls-ghostunnel
-      podman-dnsname
-      ;
   };
 
   meta = with lib; {
diff --git a/pkgs/tools/networking/ghostunnel/default.nix b/pkgs/tools/networking/ghostunnel/default.nix
index 43cfe4812909..7375d988c91a 100644
--- a/pkgs/tools/networking/ghostunnel/default.nix
+++ b/pkgs/tools/networking/ghostunnel/default.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
 
   passthru.tests = {
     nixos = nixosTests.ghostunnel;
-    podman = nixosTests.podman-tls-ghostunnel;
+    podman = nixosTests.podman.tls-ghostunnel;
   };
 
   meta = with lib; {
