From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ica-securestore: init
Date: Sat, 29 Oct 2022 18:42:15 +0000
Message-ID: <198511.patch.5f5007c693ad@nixpkgs.nixlore.dev>
In-Reply-To: <198511@nixpkgs.nixlore.dev>
References: <198511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198511/commits/5f5007c693adbeddb63908b63434074fe9e8de5d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/programs/ica-securestore.nix | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 nixos/modules/programs/ica-securestore.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad0679d6165e..11e9ad7c01a9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -174,6 +174,7 @@
   ./programs/haguichi.nix
   ./programs/hamster.nix
   ./programs/htop.nix
+  ./programs/ica-securestore.nix
   ./programs/iftop.nix
   ./programs/iotop.nix
   ./programs/java.nix
diff --git a/nixos/modules/programs/ica-securestore.nix b/nixos/modules/programs/ica-securestore.nix
new file mode 100644
index 000000000000..a3de727534f8
--- /dev/null
+++ b/nixos/modules/programs/ica-securestore.nix
@@ -0,0 +1,18 @@
+{ config, lib, pkgs, ... }:
+
+{
+  meta.maintainers = with lib.maintainers; [ jtojnar ];
+
+  options = {
+    programs.ica-securestore = {
+      enable = lib.mkEnableOption (lib.mdDoc "I.CA SecureStore smart card manager");
+    };
+  };
+
+  config = lib.mkIf config.programs.ica-securestore.enable {
+    environment.systemPackages = [
+      pkgs.ica-securestore
+    ];
+    environment.etc."ICA/cz.ica.SecureStore.ini".source = "${pkgs.ica-securestore}/etc/ICA/cz.ica.SecureStore.ini";
+  };
+}
