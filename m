From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listFilesRecursive: use local function for recursion
Date: Thu, 13 Oct 2022 17:34:02 +0000
Message-ID: <195837.patch.3ae8328ac4e5@nixpkgs.nixlore.dev>
In-Reply-To: <195837@nixpkgs.nixlore.dev>
References: <195837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195837/commits/3ae8328ac4e51f5acb74220f853c4aaff16d9868
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 0a1275e547cf..52b855d864aa 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -47,11 +47,13 @@
   # listFilesRecursive: Path -> [ Path ]
   #
   # Given a directory, return a flattened list of all files within it recursively.
-  listFilesRecursive = dir: lib.flatten (lib.mapAttrsToList (name: type:
-    if type == "directory" then
-      lib.filesystem.listFilesRecursive (dir + "/${name}")
-    else
-      dir + "/${name}"
-  ) (builtins.readDir dir));
+  listFilesRecursive = dir: let
+    recurse = dir: lib.flatten (lib.mapAttrsToList (name: type:
+      if type == "directory" then
+        recurse (dir + "/${name}")
+      else
+        dir + "/${name}"
+    ) (builtins.readDir dir));
+  in recurse dir;
 
 }
