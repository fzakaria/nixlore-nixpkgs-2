From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.discover: patch CVE-2021-28117
Date: Mon, 26 Apr 2021 19:32:38 +0000
Message-ID: <120778.patch.5788934e4f87@nixpkgs.nixlore.dev>
In-Reply-To: <120778@nixpkgs.nixlore.dev>
References: <120778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120778/commits/5788934e4f87c763c759c13019ed0aba2fb5dda8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/discover.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
index 6c49058cdc39..bef0ea234917 100644
--- a/pkgs/desktops/plasma-5/discover.nix
+++ b/pkgs/desktops/plasma-5/discover.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation,
+  mkDerivation, fetchpatch,
   extra-cmake-modules, gettext, kdoctools, python,
   appstream-qt, discount, flatpak, fwupd, ostree, packagekit-qt, pcre, utillinux,
   qtquickcontrols2,
@@ -9,6 +9,13 @@
 
 mkDerivation {
   name = "discover";
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-28117.patch";
+      url = "https://invent.kde.org/plasma/discover/-/commit/94478827aab63d2e2321f0ca9ec5553718798e60.patch";
+      sha256 = "1r7lb5vm75xk2np2fjlcddf8pwcm76iabk8bxznn6p0nif11xjal";
+    })
+  ];
   nativeBuildInputs = [ extra-cmake-modules gettext kdoctools python ];
   buildInputs = [
     # discount is needed for libmarkdown
@@ -17,7 +24,4 @@ mkDerivation {
     karchive kconfig kcrash kdbusaddons kdeclarative kio kirigami2 kitemmodels knewstuff kwindowsystem kxmlgui
     plasma-framework
   ];
-  meta.knownVulnerabilities = [
-    "https://kde.org/info/security/advisory-20210310-1.txt"
-  ];
 }
