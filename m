From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s6-rc-man-pages: init at 0.5.4.1.2
Date: Thu, 22 Jun 2023 12:03:18 +0000
Message-ID: <239183.patch.eefbed31a9a2@nixpkgs.nixlore.dev>
In-Reply-To: <239183@nixpkgs.nixlore.dev>
References: <239183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239183/commits/eefbed31a9a29fed9f448a377793506b888c8ef6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/default.nix            | 1 +
 .../skaware-packages/s6-rc-man-pages/default.nix         | 9 +++++++++
 pkgs/top-level/all-packages.nix                          | 1 +
 3 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/skaware-packages/s6-rc-man-pages/default.nix

diff --git a/pkgs/development/skaware-packages/default.nix b/pkgs/development/skaware-packages/default.nix
index 02dc064ecb72..afded05e0c08 100644
--- a/pkgs/development/skaware-packages/default.nix
+++ b/pkgs/development/skaware-packages/default.nix
@@ -30,4 +30,5 @@ lib.makeScope pkgs.newScope (self:
   s6-man-pages = callPackage ./s6-man-pages { };
   s6-networking-man-pages = callPackage ./s6-networking-man-pages { };
   s6-portable-utils-man-pages = callPackage ./s6-portable-utils-man-pages { };
+  s6-rc-man-pages = callPackage ./s6-rc-man-pages { };
 })
diff --git a/pkgs/development/skaware-packages/s6-rc-man-pages/default.nix b/pkgs/development/skaware-packages/s6-rc-man-pages/default.nix
new file mode 100644
index 000000000000..2c1df664431a
--- /dev/null
+++ b/pkgs/development/skaware-packages/s6-rc-man-pages/default.nix
@@ -0,0 +1,9 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-rc-man-pages";
+  version = "0.5.4.1.2";
+  sha256 = "Ywke3FG/xhhUd934auDB+iFRDCvy8IJs6IkirP6O/As=";
+  description = "mdoc(7) versions of the documentation for the s6-rc service manager";
+  maintainers = [ lib.maintainers.qyliss ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cd863a1871b..77cc6c100eea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24264,6 +24264,7 @@ with pkgs;
     s6-portable-utils
     s6-portable-utils-man-pages
     s6-rc
+    s6-rc-man-pages
     sdnotify-wrapper
     skalibs
     skalibs_2_10
