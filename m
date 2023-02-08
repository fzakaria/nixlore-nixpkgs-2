From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kio-admin: add meta
Date: Wed, 08 Feb 2023 13:38:08 +0000
Message-ID: <215307.patch.85dac16ffb10@nixpkgs.nixlore.dev>
In-Reply-To: <215307@nixpkgs.nixlore.dev>
References: <215307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215307/commits/85dac16ffb10ba0f848c056c54d855d6e0f53cdd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/kio-admin/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/kio-admin/default.nix b/pkgs/tools/filesystems/kio-admin/default.nix
index f7f7484cc00c..7e4a97fa255a 100644
--- a/pkgs/tools/filesystems/kio-admin/default.nix
+++ b/pkgs/tools/filesystems/kio-admin/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitLab, cmake, extra-cmake-modules, qtbase, wrapQtAppsHook, kio, ki18n, polkit-qt }:
+{ lib, stdenv, fetchFromGitLab, cmake, extra-cmake-modules, qtbase, wrapQtAppsHook, kio, ki18n, polkit-qt }:
 
 stdenv.mkDerivation rec {
   pname = "kio-admin";
@@ -14,4 +14,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
   buildInputs = [ qtbase kio ki18n polkit-qt ];
+
+  meta = with lib; {
+    description = "Manage files as administrator using the admin:// KIO protocol.";
+    homepage = "https://invent.kde.org/system/kio-admin";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ k900 ];
+  };
 }
