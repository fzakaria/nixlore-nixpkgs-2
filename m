From: "Nicolas Mattia" <nicolas@nmattia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lsyncd: build on darwin
Date: Tue, 19 Jan 2021 16:18:33 +0000
Message-ID: <109981.patch.19ade646cc56@nixpkgs.nixlore.dev>
In-Reply-To: <109981@nixpkgs.nixlore.dev>
References: <109981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109981/commits/19ade646cc56d1cf768d52bcb5382179b9f6f653
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some CMake flags that allow building lsyncd on Darwin.
---
 pkgs/applications/networking/sync/lsyncd/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/lsyncd/default.nix b/pkgs/applications/networking/sync/lsyncd/default.nix
index 2723f15dd652..66f0b1fc2064 100644
--- a/pkgs/applications/networking/sync/lsyncd/default.nix
+++ b/pkgs/applications/networking/sync/lsyncd/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
       --replace "/usr/bin/rsync" "${rsync}/bin/rsync"
   '';
 
+  # Special flags needed on Darwin:
+  # https://github.com/axkibe/lsyncd/blob/42413cabbedca429d55a5378f6e830f191f3cc86/INSTALL#L51
+  cmakeFlags = lib.optional stdenv.isDarwin [ "-DWITH_INOTIFY=OFF" "-DWITH_FSEVENTS=ON" ];
+
   dontUseCmakeBuildDir = true;
 
   buildInputs = [
@@ -37,7 +41,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/axkibe/lsyncd";
     description = "A utility that synchronizes local directories with remote targets";
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ bobvanderlinden ];
   };
 }
