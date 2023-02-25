From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seafile-shared: 8.0.3 -> 8.0.10
Date: Sat, 25 Feb 2023 11:27:54 +0000
Message-ID: <218222.patch.cb7ea3e30043@nixpkgs.nixlore.dev>
In-Reply-To: <218222@nixpkgs.nixlore.dev>
References: <218222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218222/commits/cb7ea3e300437e684cf18a92628ad185557b737c
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/seafile-shared/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/seafile-shared/default.nix b/pkgs/misc/seafile-shared/default.nix
index 6db3ab932db9..f1d7d191fb5d 100644
--- a/pkgs/misc/seafile-shared/default.nix
+++ b/pkgs/misc/seafile-shared/default.nix
@@ -1,10 +1,12 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , autoreconfHook
 , curl
 , libevent
 , libsearpc
 , libuuid
+, libwebsockets
 , pkg-config
 , python3
 , sqlite
@@ -13,13 +15,14 @@
 
 stdenv.mkDerivation rec {
   pname = "seafile-shared";
-  version = "8.0.3";
+  version = "8.0.10";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seafile";
-    rev = "0fdc14d5175979919b7c741f6bb97bfaaacbbfbe";
-    sha256 = "1cr1hvpp96s5arnzh1r5sazapcghhvbazbf7zym37yp3fy3lpya1";
+    # Upstream has a habit of retagging, tracking revision instead
+    rev = "91e5d897395c728a1e862dbdaf3d8a519c2ed73e";
+    sha256 = "sha256-mHpH9Xr4t0wP0yKo3Zc8RzjKKipJ6kgxAZbtg6pq7vE=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +38,7 @@ stdenv.mkDerivation rec {
     sqlite
     libsearpc
     libevent
+    libwebsockets
     curl
   ];
 
