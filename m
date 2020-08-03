From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swm: init at 0.4.0-alpha1
Date: Mon, 03 Aug 2020 04:38:29 +0000
Message-ID: <94588.patch.3bbe6f225769@nixpkgs.nixlore.dev>
In-Reply-To: <94588@nixpkgs.nixlore.dev>
References: <94588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94588/commits/3bbe6f225769a49cfa93fadb5d3c8d43c7173d71
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/swm/default.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/tools/swm/default.nix

diff --git a/pkgs/development/tools/swm/default.nix b/pkgs/development/tools/swm/default.nix
new file mode 100644
index 000000000000..7769b4a6fc4d
--- /dev/null
+++ b/pkgs/development/tools/swm/default.nix
@@ -0,0 +1,12 @@
+{ callPackage }:
+
+let
+  version = "0.4.0-alpha1";
+  sha256 = "17s6ccwg4240b6ykam27pz4kisyfm977rh1zzzx6ykarqi0x2fkf";
+
+  swm-src = builtins.fetchTarball {
+    url = "https://github.com/kalbasit/swm/archive/v${version}.tar.gz";
+    inherit sha256;
+  };
+in
+  callPackage swm-src { inherit version; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6d406907ac6..25694bda1dc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -165,6 +165,8 @@ in
 
   clj-kondo = callPackage ../development/tools/clj-kondo { };
 
+  swm = callPackage ../development/tools/swm { };
+
   cmark = callPackage ../development/libraries/cmark { };
 
   cm256cc = callPackage ../development/libraries/cm256cc {  };
