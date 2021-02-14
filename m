From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] s6-man-pages: init at 2.10.0.3.1
Date: Sun, 14 Feb 2021 13:44:39 +0000
Message-ID: <113118.patch.4b155c73fcee@nixpkgs.nixlore.dev>
In-Reply-To: <113118@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118/commits/4b155c73fcee0b3dc1f3176c39f4d8a4f4840b10
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/s6-man-pages/default.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                  |  5 +++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/data/documentation/s6-man-pages/default.nix

diff --git a/pkgs/data/documentation/s6-man-pages/default.nix b/pkgs/data/documentation/s6-man-pages/default.nix
new file mode 100644
index 000000000000..78e3d1a3b866
--- /dev/null
+++ b/pkgs/data/documentation/s6-man-pages/default.nix
@@ -0,0 +1,10 @@
+{ lib, buildManPages }:
+
+buildManPages {
+  pname = "s6-man-pages";
+  version = "2.10.0.3.1";
+  sha256 = "0q9b6v7kbyjsh390s4bw80kjdp92kih609vlmnpl1qzyrr6kivsg";
+  description = "Port of the documentation for the s6 supervision suite to mdoc";
+  sections = [ 1 7 ];
+  maintainers = [ lib.maintainers.sternenseemann ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9300146b4bcf..f268c181fc08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18613,6 +18613,9 @@ with pkgs;
     s6-networking = callPackage ../tools/networking/s6-networking { };
     s6-portable-utils = callPackage ../tools/misc/s6-portable-utils { };
     s6-rc = callPackage ../tools/system/s6-rc { };
+    s6-man-pages = callPackage ../data/documentation/s6-man-pages {
+      inherit buildManPages;
+    };
 
     mdevd = callPackage ../os-specific/linux/mdevd { };
     nsss = callPackage ../development/libraries/nsss { };
@@ -23025,6 +23028,8 @@ with pkgs;
 
   open-fonts = callPackage ../data/fonts/open-fonts { };
 
+  s6-man-pages = skawarePackages.s6-man-pages;
+
   scientifica = callPackage ../data/fonts/scientifica { };
 
   siji = callPackage ../data/fonts/siji
