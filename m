From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] s6-portable-utils-man-pages: init at 2.2.5.0.1
Date: Thu, 30 Jun 2022 05:30:05 +0000
Message-ID: <179668.patch.04c157c4b6cf@nixpkgs.nixlore.dev>
In-Reply-To: <179668@nixpkgs.nixlore.dev>
References: <179668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179668/commits/04c157c4b6cf68ab2c984c57541e2ef3cb883e7f
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../s6-portable-utils-man-pages/default.nix              | 9 +++++++++
 pkgs/top-level/all-packages.nix                          | 5 +++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/data/documentation/s6-portable-utils-man-pages/default.nix

diff --git a/pkgs/data/documentation/s6-portable-utils-man-pages/default.nix b/pkgs/data/documentation/s6-portable-utils-man-pages/default.nix
new file mode 100644
index 000000000000..6380071d7629
--- /dev/null
+++ b/pkgs/data/documentation/s6-portable-utils-man-pages/default.nix
@@ -0,0 +1,9 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-portable-utils-man-pages";
+  version = "2.2.5.0.1";
+  sha256 = "sha256-pIh+PKqKJTkaHyYrbWEEzdGDSzEO9E+ekTovu4SVSs4=";
+  description = "Port of the documentation for the s6-portable-utils suite to mdoc";
+  maintainers = [ lib.maintainers.somasis ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67288bd653a9..bc3db44f54d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20883,6 +20883,9 @@ with pkgs;
     s6-networking-man-pages = callPackage ../data/documentation/s6-networking-man-pages {
       inherit buildManPages;
     };
+    s6-portable-utils-man-pages = callPackage ../data/documentation/s6-portable-utils-man-pages {
+      inherit buildManPages;
+    };
 
     mdevd = callPackage ../os-specific/linux/mdevd { };
     nsss = callPackage ../development/libraries/nsss { };
@@ -25241,6 +25244,8 @@ with pkgs;
 
   s6-networking-man-pages = skawarePackages.s6-networking-man-pages;
 
+  s6-portable-utils-man-pages = skawarePackages.s6-portable-utils-man-pages;
+
   scientifica = callPackage ../data/fonts/scientifica { };
 
   siji = callPackage ../data/fonts/siji
