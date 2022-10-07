From: "cidkidnix" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg-config: fix aarch32 android
Date: Fri, 07 Oct 2022 01:01:33 +0000
Message-ID: <194843.patch.0e8dee61f0f6@nixpkgs.nixlore.dev>
In-Reply-To: <194843@nixpkgs.nixlore.dev>
References: <194843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194843/commits/0e8dee61f0f6f205cb81858fcd627bb41c89e648
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/pkg-config/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
index 70370e421261..2f09b7322548 100644
--- a/pkgs/development/tools/misc/pkg-config/default.nix
+++ b/pkgs/development/tools/misc/pkg-config/default.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation rec {
          "glib_cv_uscore=no"
          "ac_cv_func_posix_getpwuid_r=yes"
          "ac_cv_func_posix_getgrgid_r=yes"
-       ];
+       ]
+    ++ optional (stdenv.hostPlatform.useAndroidPrebuilt && stdenv.targetPlatform.isAarch32) [
+      "CFLAGS=-Wno-implicit-function-declaration"
+    ];
 
   enableParallelBuilding = true;
   doCheck = true;
