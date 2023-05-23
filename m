From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.filesystem.pathType: Use new builtins.readFileType if available
Date: Tue, 23 May 2023 07:32:50 +0000
Message-ID: <233560.patch.7e50a2399ed6@nixpkgs.nixlore.dev>
In-Reply-To: <233560@nixpkgs.nixlore.dev>
References: <233560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233560/commits/7e50a2399ed696c97f35aed8e2a5d7073d2c2705
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Robert Hensing <robert@roberthensing.nl>
(cherry picked from commit fcaa2b1097e46c286b4651f5f2d7653f52ae860b)
---
 lib/filesystem.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 6dfd273b0a55..37b60e4fe11e 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -32,17 +32,21 @@ in
       pathType /some/file.nix
       => "regular"
   */
-  pathType = path:
-    if ! pathExists path
-    # Fail irrecoverably to mimic the historic behavior of this function and
-    # the new builtins.readFileType
-    then abort "lib.filesystem.pathType: Path ${toString path} does not exist."
-    # The filesystem root is the only path where `dirOf / == /` and
-    # `baseNameOf /` is not valid. We can detect this and directly return
-    # "directory", since we know the filesystem root can't be anything else.
-    else if dirOf path == path
-    then "directory"
-    else (readDir (dirOf path)).${baseNameOf path};
+  pathType =
+    builtins.readFileType or
+    # Nix <2.14 compatibility shim
+    (path:
+      if ! pathExists path
+      # Fail irrecoverably to mimic the historic behavior of this function and
+      # the new builtins.readFileType
+      then abort "lib.filesystem.pathType: Path ${toString path} does not exist."
+      # The filesystem root is the only path where `dirOf / == /` and
+      # `baseNameOf /` is not valid. We can detect this and directly return
+      # "directory", since we know the filesystem root can't be anything else.
+      else if dirOf path == path
+      then "directory"
+      else (readDir (dirOf path)).${baseNameOf path}
+    );
 
   /*
     Whether a path exists and is a directory.
