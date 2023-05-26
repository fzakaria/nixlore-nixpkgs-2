From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.path.hasPrefix: init
Date: Fri, 26 May 2023 20:43:17 +0000
Message-ID: <234297.patch.34eca45be59b@nixpkgs.nixlore.dev>
In-Reply-To: <234297@nixpkgs.nixlore.dev>
References: <234297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234297/commits/34eca45be59b43a3b98cf64e672d7c1f1574631a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name is borrowed from the lib.strings function, in the spirit of
Rust's std::path library reusing names from std::string methods, but
for more path-appropriate behaviour.
---
 lib/path/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index a4a08668ae62..bdcc4760798f 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -149,6 +149,24 @@ in /* No rec! Add dependencies on this file at the top. */ {
           ${subpathInvalidReason subpath}'';
     path + ("/" + subpath);
 
+  /*
+    Test whether one path is a child of another.
+    This is just based on the string values of the provided paths.
+    It does not access the filesystem.
+
+    Type: sourceLike -> Path|String -> Path|String -> bool
+
+    Examples:
+      path.hasPrefix "foo" "foo/bar" # => true
+      path.hasPrefix "foo" "foo" # => true
+      path.hasPrefix "food" "foo" => false
+      path.hasPrefix "foo/bar" "foo" # => false
+   */
+  hasPrefix = parent: child:
+    assert lib.isPath parent;
+    assert lib.isPath child;
+    lib.hasPrefix "${toString parent}/" "${toString child}/";
+
   /* Whether a value is a valid subpath string.
 
   - The value is a string
