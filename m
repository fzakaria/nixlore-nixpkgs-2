From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libreoffice: use vendored mdds
Date: Wed, 27 Sep 2023 18:18:33 +0000
Message-ID: <257688.patch.0cd1d0de036e@nixpkgs.nixlore.dev>
In-Reply-To: <257688@nixpkgs.nixlore.dev>
References: <257688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257688/commits/0cd1d0de036e153bc362ad0ed2d618cbf3782759
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 70df53f1eb6b..627d14f6bb78 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -66,7 +66,6 @@
 , libcdr
 , lcms
 , unixODBC
-, mdds
 , sane-backends
 , mythes
 , libexttextcat
@@ -468,8 +467,9 @@ in
     "--without-system-libqxp"
     "--without-system-dragonbox"
     "--without-system-libfixmath"
-    "--with-system-mdds"
     # https://github.com/NixOS/nixpkgs/commit/5c5362427a3fa9aefccfca9e531492a8735d4e6f
+    # https://github.com/NixOS/nixpkgs/issues/212556, but we need mdds 2.1 for libreoffice 7.6+
+    "--without-system-mdds"
     "--without-system-orcus"
     "--without-system-xmlsec"
     "--without-system-cuckoo"
@@ -565,7 +565,6 @@ in
     libxshmfence
     libxslt
     libzmf
-    mdds
     mythes
     ncurses
     neon
