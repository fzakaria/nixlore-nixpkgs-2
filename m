From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] execline-man-pages: init at 2.8.0.1.1
Date: Sun, 14 Feb 2021 13:44:38 +0000
Message-ID: <113118.patch.f73fe4809ea7@nixpkgs.nixlore.dev>
In-Reply-To: <113118@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118/commits/f73fe4809ea73ad53b07fc86234a94e7d2123ff8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/execline-man-pages/default.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                        |  6 ++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/data/documentation/execline-man-pages/default.nix

diff --git a/pkgs/data/documentation/execline-man-pages/default.nix b/pkgs/data/documentation/execline-man-pages/default.nix
new file mode 100644
index 000000000000..9e325b79748a
--- /dev/null
+++ b/pkgs/data/documentation/execline-man-pages/default.nix
@@ -0,0 +1,10 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "execline-man-pages";
+  version = "2.8.0.1.1";
+  sha256 = "0xv9v39na1qnd8cm4v7xb8wa4ap3djq20iws0lrqz7vn1w40i8b4";
+  description = "Port of the documentation for the execline suite to mdoc";
+  sections = [ 1 7 ];
+  maintainers = [ lib.maintainers.sternenseemann ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2c37b30cc65..9300146b4bcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18602,6 +18602,10 @@ with pkgs;
     skalibs = callPackage ../development/libraries/skalibs { };
     execline = callPackage ../tools/misc/execline { };
 
+    execline-man-pages = callPackage ../data/documentation/execline-man-pages {
+      inherit buildManPages;
+    };
+
     s6 = callPackage ../tools/system/s6 { };
     s6-dns = callPackage ../tools/networking/s6-dns { };
     s6-linux-init = callPackage ../os-specific/linux/s6-linux-init { };
@@ -22503,6 +22507,8 @@ with pkgs;
 
   envdir = callPackage ../tools/misc/envdir-go { };
 
+  execline-man-pages = skawarePackages.execline-man-pages;
+
   fantasque-sans-mono = callPackage ../data/fonts/fantasque-sans-mono {};
 
   fira = callPackage ../data/fonts/fira { };
