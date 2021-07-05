From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: test athUserRegulatoryDomain builds with default kernel
Date: Mon, 05 Jul 2021 12:25:22 +0000
Message-ID: <129321.patch.3aba96b58324@nixpkgs.nixlore.dev>
In-Reply-To: <129321@nixpkgs.nixlore.dev>
References: <129321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129321/commits/3aba96b58324d26ecbc276caf8aa27079865c0b9
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  2 +-
 nixos/tests/kernel-ath-user-regd.nix        | 23 +++++++++++++++++++++
 nixos/tests/kernel-latest-ath-user-regd.nix | 17 ---------------
 3 files changed, 24 insertions(+), 18 deletions(-)
 create mode 100644 nixos/tests/kernel-ath-user-regd.nix
 delete mode 100644 nixos/tests/kernel-latest-ath-user-regd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 741606732144..bac4322355b5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -207,7 +207,7 @@ in
   keepassxc = handleTest ./keepassxc.nix {};
   kerberos = handleTest ./kerberos/default.nix {};
   kernel-generic = handleTest ./kernel-generic.nix {};
-  kernel-latest-ath-user-regd = handleTest ./kernel-latest-ath-user-regd.nix {};
+  kernel-ath-user-regd = handleTest ./kernel-ath-user-regd.nix {};
   keycloak = discoverTests (import ./keycloak.nix);
   keymap = handleTest ./keymap.nix {};
   knot = handleTest ./knot.nix {};
diff --git a/nixos/tests/kernel-ath-user-regd.nix b/nixos/tests/kernel-ath-user-regd.nix
new file mode 100644
index 000000000000..a9897a0c09f2
--- /dev/null
+++ b/nixos/tests/kernel-ath-user-regd.nix
@@ -0,0 +1,23 @@
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "kernel-ath-user-regd";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ veehaitch ];
+  };
+
+  default = { pkgs, ... }:
+    {
+      networking.wireless.athUserRegulatoryDomain = true;
+    };
+
+  latest = { pkgs, ... }:
+    {
+      boot.kernelPackages = pkgs.linuxPackages_latest;
+      networking.wireless.athUserRegulatoryDomain = true;
+    };
+
+  testScript =
+    ''
+      assert "CONFIG_ATH_USER_REGD=y" in default.succeed("zcat /proc/config.gz")
+      assert "CONFIG_ATH_USER_REGD=y" in latest.succeed("zcat /proc/config.gz")
+    '';
+})
diff --git a/nixos/tests/kernel-latest-ath-user-regd.nix b/nixos/tests/kernel-latest-ath-user-regd.nix
deleted file mode 100644
index 11a3959e692e..000000000000
--- a/nixos/tests/kernel-latest-ath-user-regd.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ...} : {
-  name = "kernel-latest-ath-user-regd";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ veehaitch ];
-  };
-
-  machine = { pkgs, ... }:
-    {
-      boot.kernelPackages = pkgs.linuxPackages_latest;
-      networking.wireless.athUserRegulatoryDomain = true;
-    };
-
-  testScript =
-    ''
-      assert "CONFIG_ATH_USER_REGD=y" in machine.succeed("zcat /proc/config.gz")
-    '';
-})
