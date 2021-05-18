From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] php.extensions: Don't hog pre- and postPatch in mkExtension
Date: Tue, 18 May 2021 15:46:29 +0000
Message-ID: <123535.patch.72b4e7fceab0@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/72b4e7fceab06834a9a156f72e198c1814d51d7e
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 921df5f4232f..bdfa411e6ef1 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -201,6 +201,8 @@ lib.makeScope pkgs.newScope (self: with self; {
       , internalDeps ? []
       , postPhpize ? ""
       , preCheck ? ""
+      , prePatch ? ""
+      , postPatch ? ""
       , buildInputs ? []
       , zendExtension ? false
       , doCheck ? true
@@ -223,8 +225,15 @@ lib.makeScope pkgs.newScope (self: with self; {
       inherit configureFlags internalDeps buildInputs
         zendExtension doCheck;
 
-      prePatch = "pushd ../..";
-      postPatch = "popd";
+      prePatch = ''
+        ${prePatch}
+        pushd ../..
+      '';
+
+      postPatch = ''
+        popd
+        ${postPatch}
+      '';
 
       preConfigure = ''
         nullglobRestore=$(shopt -p nullglob)
@@ -290,8 +299,7 @@ lib.makeScope pkgs.newScope (self: with self; {
           })
         ];
         # For some reason `patch` fails to remove these files correctly.
-        # Since `postPatch` is already used in `mkExtension`, we have to make it here.
-        preCheck = ''
+        postPatch = ''
           rm tests/bug43364.phpt
           rm tests/bug80268.phpt
         '';
