From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] nimPackages.syndicate: 20230530 -> 20230801
Date: Wed, 02 Aug 2023 14:41:56 +0000
Message-ID: <246800.patch.0b1823aa649f@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/0b1823aa649f5db57dd17cb0b6d8508bc8629a01
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/preserves/default.nix           | 16 ++++++++--------
 .../nim-packages/syndicate/default.nix           | 15 ++++++++-------
 2 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/nim-packages/preserves/default.nix b/pkgs/development/nim-packages/preserves/default.nix
index d48f7830e71f..2a795584adb5 100644
--- a/pkgs/development/nim-packages/preserves/default.nix
+++ b/pkgs/development/nim-packages/preserves/default.nix
@@ -1,21 +1,21 @@
 { lib, stdenv, buildNimPackage, fetchFromGitea, nim-unwrapped, npeg }:
 
-buildNimPackage rec {
+buildNimPackage (final: prev: {
   pname = "preserves";
-  version = "20230530";
+  version = "20230801";
   src = fetchFromGitea {
     domain = "git.syndicate-lang.org";
     owner = "ehmry";
-    repo = "${pname}-nim";
-    rev = version;
-    hash = "sha256-IRIBGjv4po8VyL873v++ovqz8Vg6a9Qbh/M1fxpQXvY=";
+    repo = "preserves-nim";
+    rev = final.version;
+    hash = "sha256-60QsbXMYYfEWvXQAXu7XSpvg2J9YaGKDkDrfclcK6pc=";
   };
   propagatedBuildInputs = [ npeg ];
-  nimFlags = [ "--path:${nim-unwrapped}/nim" ];
+  nimFlags = [ "--mm:refc" "--path:${nim-unwrapped}/nim" "--threads:off" ];
   doCheck = !stdenv.isDarwin;
-  meta = src.meta // {
+  meta = final.src.meta // {
     description = "Nim implementation of the Preserves data language";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ ehmry ];
   };
-}
+})
diff --git a/pkgs/development/nim-packages/syndicate/default.nix b/pkgs/development/nim-packages/syndicate/default.nix
index e22455ad9098..63fb28442424 100644
--- a/pkgs/development/nim-packages/syndicate/default.nix
+++ b/pkgs/development/nim-packages/syndicate/default.nix
@@ -1,19 +1,20 @@
 { lib, buildNimPackage, fetchFromGitea, hashlib, preserves }:
 
-buildNimPackage rec {
+buildNimPackage (final: prev: {
   pname = "syndicate";
-  version = "20230530";
+  version = "20230801";
   src = fetchFromGitea {
     domain = "git.syndicate-lang.org";
     owner = "ehmry";
-    repo = "${pname}-nim";
-    rev = version;
-    hash = "sha256-lUHoMSQwUlz9EDMvpFL9GlrwbwMvZDILSmuakONwe50=";
+    repo = "syndicate-nim";
+    rev = final.version;
+    hash = "sha256-/mZGWVdQ5FtZf2snPIjTG2tNFVzxQmxvkKuLCAGARYs=";
   };
   propagatedBuildInputs = [ hashlib preserves ];
-  meta = src.meta // {
+  nimFlags = [ "--mm:refc" "--threads:off" ];
+  meta = final.src.meta // {
     description = "Nim implementation of the Syndicated Actor model";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ ehmry ];
   };
-}
+})
