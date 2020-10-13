From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ultralist: rename from todolist
Date: Tue, 13 Oct 2020 20:57:18 +0000
Message-ID: <100447.patch.5b82aad3f98d@nixpkgs.nixlore.dev>
In-Reply-To: <100447@nixpkgs.nixlore.dev>
References: <100447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100447/commits/5b82aad3f98d8dfee10761d380d3bcda9b07af7a
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://github.com/ultralist/ultralist/issues/136.
---
 pkgs/applications/misc/todolist/default.nix  | 22 --------------------
 pkgs/applications/misc/ultralist/default.nix | 22 ++++++++++++++++++++
 pkgs/top-level/aliases.nix                   |  2 ++
 pkgs/top-level/all-packages.nix              |  4 ++--
 4 files changed, 26 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/applications/misc/todolist/default.nix
 create mode 100644 pkgs/applications/misc/ultralist/default.nix

diff --git a/pkgs/applications/misc/todolist/default.nix b/pkgs/applications/misc/todolist/default.nix
deleted file mode 100644
index e678da0a4360..000000000000
--- a/pkgs/applications/misc/todolist/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, stdenv, buildGoPackage, fetchFromGitHub }:
-
-buildGoPackage rec {
-  pname = "todolist";
-  version = "v0.8.1";
-
-  goPackagePath = "github.com/gammons/todolist";
-
-  src = fetchFromGitHub {
-    owner = "gammons";
-    repo = "todolist";
-    rev = version;
-    sha256 = "0dazfymby5xm4482p9cyj23djmkz5q7g79cqm2d85mczvz7vks8p";
-  };
-
-  meta = with lib; {
-    description = "Simple GTD-style todo list for the command line";
-    homepage = "http://todolist.site";
-    license = licenses.mit;
-    maintainers = with maintainers; [ uvnikita ];
-  };
-}
diff --git a/pkgs/applications/misc/ultralist/default.nix b/pkgs/applications/misc/ultralist/default.nix
new file mode 100644
index 000000000000..bc209c9afee5
--- /dev/null
+++ b/pkgs/applications/misc/ultralist/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "ultralist";
+  version = "v0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "ultralist";
+    repo = "ultralist";
+    rev = version;
+    sha256 = "0dazfymby5xm4482p9cyj23djmkz5q7g79cqm2d85mczvz7vks8p";
+  };
+
+  vendorSha256 = null;
+
+  meta = with lib; {
+    description = "Simple GTD-style todo list for the command line";
+    homepage = "https://ultralist.io";
+    license = licenses.mit;
+    maintainers = with maintainers; [ uvnikita ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f95c6e8bc515..001475094bf4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -794,6 +794,8 @@ mapAliases ({
 
   gcc-snapshot = throw "gcc-snapshot: Marked as broken for >2 years, additionally this 'snapshot' pointed to a fairly old one from gcc7.";
 
+  todolist = throw "todolist is now ultralist."; # added 2020-12-27
+
   /* Cleanup before 21.03 */
   riot-desktop = throw "riot-desktop is now element-desktop!";
   riot-web = throw "riot-web is now element-web";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b080f3d3b819..83269f6293ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12456,8 +12456,6 @@ in
 
   todoist-electron = callPackage ../applications/misc/todoist-electron { };
 
-  todolist = callPackage ../applications/misc/todolist { };
-
   travis = callPackage ../development/tools/misc/travis { };
 
   tree-sitter = callPackage ../development/tools/parsing/tree-sitter {
@@ -20575,6 +20573,8 @@ in
 
   ultimate-oldschool-pc-font-pack = callPackage ../data/fonts/ultimate-oldschool-pc-font-pack { };
 
+  ultralist = callPackage ../applications/misc/ultralist { };
+
   undefined-medium = callPackage ../data/fonts/undefined-medium { };
 
   uni-vga = callPackage ../data/fonts/uni-vga
