From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] s6-networking-man-pages: init at 2.4.1.1.1
Date: Sun, 14 Feb 2021 13:44:40 +0000
Message-ID: <113118.patch.3ac7937b2cfe@nixpkgs.nixlore.dev>
In-Reply-To: <113118@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118/commits/3ac7937b2cfe27069fa98dfa4bb108a42765ccee
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../documentation/s6-networking-man-pages/default.nix  | 10 ++++++++++
 pkgs/top-level/all-packages.nix                        |  5 +++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/data/documentation/s6-networking-man-pages/default.nix

diff --git a/pkgs/data/documentation/s6-networking-man-pages/default.nix b/pkgs/data/documentation/s6-networking-man-pages/default.nix
new file mode 100644
index 000000000000..4177b502b5e5
--- /dev/null
+++ b/pkgs/data/documentation/s6-networking-man-pages/default.nix
@@ -0,0 +1,10 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-networking-man-pages";
+  version = "2.4.1.1.1";
+  sha256 = "1qrqzm2r4rxf8hglz8k4laknjqcx1y0z1kjf636z91w1077qg0pn";
+  description = "Port of the documentation for the s6-networking suite to mdoc";
+  sections = [ 1 7 ];
+  maintainers = [ lib.maintainers.sternenseemann ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f268c181fc08..967635889a06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18616,6 +18616,9 @@ with pkgs;
     s6-man-pages = callPackage ../data/documentation/s6-man-pages {
       inherit buildManPages;
     };
+    s6-networking-man-pages = callPackage ../data/documentation/s6-networking-man-pages {
+      inherit buildManPages;
+    };
 
     mdevd = callPackage ../os-specific/linux/mdevd { };
     nsss = callPackage ../development/libraries/nsss { };
@@ -23030,6 +23033,8 @@ with pkgs;
 
   s6-man-pages = skawarePackages.s6-man-pages;
 
+  s6-networking-man-pages = skawarePackages.s6-networking-man-pages;
+
   scientifica = callPackage ../data/fonts/scientifica { };
 
   siji = callPackage ../data/fonts/siji
