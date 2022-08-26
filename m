From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: Add find and findSuffix to lib.filesystem
Date: Fri, 26 Aug 2022 05:22:22 +0000
Message-ID: <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
In-Reply-To: <188354@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354/commits/782b27b50274d9b2cb74bad3259faa4b024c9531
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add friendly functions to easily return a filtered list of files within
a directory that match the given suffix or builtins.match regex. This
would be similar to the common use case of `find x -name "*.y"` in
shell.

Co-authored-by: Benoit de Chezelles <bew@users.noreply.github.com>
Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/filesystem.nix | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 948196055203..50ad1ecae4c0 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -76,4 +76,48 @@ in
       dir + "/${name}"
   ) (builtins.readDir dir));
 
+  # findBySuffix: String -> Path -> [ Path ]
+  #
+  # Given a suffix and directory, return a filtered list containing the full
+  # path to all files matching the given suffix recursively.
+  #
+  # NOTE: If the path parameter is a derivation output, the derivation must be built
+  #       before evaluation can proceed. This is commonly called "import from derivation"
+  #       or IFD. Unlike a normal dependency, this creates a sequential bottleneck.
+  #       If possible, process such directories in a build script instead of the Nix language.
+  #       Nixpkgs disallows import from derivation. If the path parameter is a local directory,
+  #       this note does not apply.
+  #
+  # Example:
+  #   findSuffix ".h" ./src
+  #
+  # Returns:
+  #  [ "./src/foo.h" ]
+  findSuffix = suffix: dir: (builtins.filter
+    (x: (lib.hasSuffix suffix (toString x)))
+      (lib.filesystem.listFilesRecursive dir)
+  );
+
+  # find: String -> Path -> [ Path ]
+  #
+  # Given a POSIX regular expression and directory, return a filtered list containing the full
+  # path to all files matching the given regex recursively.
+  #
+  # NOTE: If the path parameter is a derivation output, the derivation must be built
+  #       before evaluation can proceed. This is commonly called "import from derivation"
+  #       or IFD. Unlike a normal dependency, this creates a sequential bottleneck.
+  #       If possible, process such directories in a build script instead of the Nix language.
+  #       Nixpkgs disallows import from derivation. If the path parameter is a local directory,
+  #       this note does not apply.
+  #
+  # Example:
+  #   find ".+\\.h" ./src
+  #
+  # Returns:
+  #  [ "./src/foo.h" ]
+  find = pattern: dir: (builtins.filter
+    (x: ((builtins.match pattern (toString x)) != null))
+      (lib.filesystem.listFilesRecursive dir)
+  );
+
 }
