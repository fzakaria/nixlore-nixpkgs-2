From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: add really
Date: Thu, 05 Oct 2023 10:21:06 +0000
Message-ID: <259159.patch.b7279c226d9b@nixpkgs.nixlore.dev>
In-Reply-To: <259159@nixpkgs.nixlore.dev>
References: <259159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259159/commits/b7279c226d9b77321d2449f2d8a9b73649a3984b
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/security/really.nix  | 17 +++++++++++++++++
 pkgs/by-name/re/really/package.nix | 23 +++++++++++++++++++++++
 3 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/security/really.nix
 create mode 100644 pkgs/by-name/re/really/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ec6f410a48f6..35b06c259ae1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -308,6 +308,7 @@
   ./security/pam_usb.nix
   ./security/please.nix
   ./security/polkit.nix
+  ./security/really.nix
   ./security/rngd.nix
   ./security/rtkit.nix
   ./security/sudo.nix
diff --git a/nixos/modules/security/really.nix b/nixos/modules/security/really.nix
new file mode 100644
index 000000000000..2d652b63cbf8
--- /dev/null
+++ b/nixos/modules/security/really.nix
@@ -0,0 +1,17 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.security.really;
+in {
+  options.security.really = {
+    enable = lib.mkEnableOption "really";
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.wrappers.really = {
+      setuid = true;
+      owner = "root";
+      group = "root";
+      source = "${pkgs.really}/bin/really";
+    };
+  };
+}
diff --git a/pkgs/by-name/re/really/package.nix b/pkgs/by-name/re/really/package.nix
new file mode 100644
index 000000000000..379793fd0631
--- /dev/null
+++ b/pkgs/by-name/re/really/package.nix
@@ -0,0 +1,23 @@
+{ stdenv }:
+stdenv.mkDerivation rec {
+  name = "really";
+  version = "";
+
+  src = fetchGit {
+    url = "https://www.chiark.greenend.org.uk/ucgi/~ian/githttp/chiark-utils.git";
+    rev = "310750eda00f8825bcde2f4f7cbd786a9f81fe01";
+  };
+
+  nativeBuildInputs = [
+  ];
+
+  buildPhase = ''
+    gcc -o really -DREALLY_CHECK_GID=0 cprogs/{really.c,myopt.c}
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/man/man8}
+    cp really $out/bin
+    cp cprogs/really.8 $out/share/man/man8
+  '';
+}
