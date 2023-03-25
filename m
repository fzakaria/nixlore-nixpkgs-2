From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] Update reference documentation after recent commits
Date: Sat, 25 Mar 2023 01:14:08 +0000
Message-ID: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/80e6630e56e3fbe09fc851cada03ff83cee55dc7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/fileset.section.md | 139 ++++++++++++++++++++-----------
 1 file changed, 89 insertions(+), 50 deletions(-)

diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
index 626ac815b3c3..cb113486735f 100644
--- a/doc/functions/fileset.section.md
+++ b/doc/functions/fileset.section.md
@@ -104,16 +104,16 @@ fileFilter
   - main.c (regular)
 ```
 
-File sets can be added to the Nix store using the [`addToStore`](#function-library-lib.fileset.addToStore) function. This function requires the `entryPoint` argument to indicate where the resulting string (via `outPath`, see [`toString`](https://nixos.org/manual/nix/stable/language/builtins.html?highlight=outPath#builtins-toString)) should be focused on, meaning that when you `cd ${addToStore ...}`, the files will be available at paths relative to `entryPoint`:
+File sets can be added to the Nix store using the [`toSource`](#function-library-lib.fileset.toSource) function. This function returns a string-coercible value via `outPath`, meaning it can be used directly as directory in `src` or other uses.
 ```nix
-nix-repl> addToStore {
-            entryPoint = ./.;
+nix-repl> toSource {
+            root = ./.;
             fileset = union ./Makefile ./src;
           }
 {
+  # ...
+  origSrc = /home/user/my/project;
   outPath = "/nix/store/4p6kpi1znyvih3qjzrzcwbh9sx1qdjpj-source";
-  root = "/nix/store/4p6kpi1znyvih3qjzrzcwbh9sx1qdjpj-source";
-  subpath = "./.";
 }
 
 $ cd /nix/store/4p6kpi1znyvih3qjzrzcwbh9sx1qdjpj-source
@@ -126,81 +126,120 @@ $ find .
 ./Makefile
 ```
 
-Sometimes we also want to make files outside of the `entryPoint` accessible. This can be done using the optional `base` argument:
-
+We can use this to declare the source of a derivation:
 ```nix
-nix-repl> addToStore {
-            base = ../.;
-            entryPoint = ./.;
-            fileset = unions [
-              ./Makefile
-              ./src
-              # This file is not in ./.!
-              ../utils.nix
-            ];
-          }
-{
-  outPath = "/nix/store/348vyqsfz2rijgzxpks9x2yjpxvh073w-source/project";
-  root = "/nix/store/348vyqsfz2rijgzxpks9x2yjpxvh073w-source";
-  subpath = "./project";
+# default.nix
+with import <nixpkgs> {};
+stdenv.mkDerivation {
+  name = "my-project";
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.traceVal {} (lib.fileset.unions [
+      ./Makefile
+      ./src
+    ]);
+  };
+  dontBuild = true;
+  installPhase = ''
+    find . > $out
+  '';
 }
+```
 
-$ cd /nix/store/348vyqsfz2rijgzxpks9x2yjpxvh073w-source/project
+```
+$ nix-build
+trace: /home/user/my/project
+trace: - Makefile (regular)
+trace: - src (recursive directory)
+/nix/store/zz7b9zndh6575kagkdy9277zi9dmhz5f-my-project
 
-$ find .
+$ cat result
 .
 ./Makefile
 ./src
-./src/main.h
 ./src/main.c
-
-$ cat ../utils.nix
-# These are utils!
+./src/main.h
 ```
 
-As you can see, when changing to the `outPath` directory, we can still find the same files as before, but now we also have access to `../utils.nix`.
+Sometimes we also want to make files outside the current `root` accessible. We can do this by setting the `root` to higher up:
+```nix
+lib.fileset.toSource {
+  root = ../.;
+  fileset = lib.fileset.unions [
+    ./Makefile
+    ./src
+    ../utils.nix
+  ];
+};
+```
 
-Note however that the directory name `project` is included in the store path, meaning that the hashes will change when you rename that directory.
-Therefore `base` should not be set higher up than the current version control root directory, otherwise the result can change even when no files in the directory changed.
+However, we notice that the resulting file structure in the build directory changed:
+```
+$ nix-build && cat result
+.
+./utils.nix
+./foo
+./foo/src
+./foo/src/main.c
+./foo/src/main.h
+./foo/Makefile
+```
 
-Lastly, here's an example of how we can define derivation sources using file sets using [`addToStore`](#function-library-lib.fileset.addToStore):
+In order to prevent this we can use `srcWorkDir` to specify the local directory to start the build from:
 ```nix
 # default.nix
 with import <nixpkgs> {};
-let
-  fs = lib.fileset;
-  sourceFiles = fs.unions [
-    ./Makefile
-    ./src
-  ];
-in
-fs.trace {} sourceFiles
 stdenv.mkDerivation {
   name = "my-project";
-  src = fs.addToStore {
-    entryPoint = ./.;
-    fileset = sourceFiles;
+  src = lib.fileset.toSource {
+    root = ../.;
+    fileset = lib.fileset.unions [
+      ./Makefile
+      ./src
+      ../utils.nix
+    ];
   };
+  # Make sure the build starts in ./.
+  srcWorkDir = ./.;
+
   dontBuild = true;
   installPhase = ''
     find . > $out
+    echo "Utils: $(cat ../utils.nix)" >> $out
   '';
 }
 ```
 
 ```
-$ nix-build
-trace: /home/user/my/project
-trace: - Makefile (regular)
-trace: - src (recursive directory)
-/nix/store/zz7b9zndh6575kagkdy9277zi9dmhz5f-my-project
-
-$ cat result
+$ nix-build && cat result
 .
+./Makefile
 ./src
 ./src/main.h
 ./src/main.c
-./Makefile
+Utils: # These are utils!
+```
+
+However for more convenience there's integration of file set functionality into `stdenv.mkDerivation` using the `srcFileset` attribute, which then doesn't require setting `root` anymore:
+
+```
+# default.nix
+with import <nixpkgs> {};
+stdenv.mkDerivation {
+  name = "my-project";
+  srcFileset = lib.fileset.unions [
+    ./Makefile
+    ./src
+    ../utils.nix
+  ];
+  srcWorkDir = ./.;
+
+  dontBuild = true;
+  installPhase = ''
+    find . > $out
+    echo "Utils: $(cat ../utils.nix)" >> $out
+  '';
+}
 ```
 
 This covers the basics of almost all functions available, see the full reference [here](#sec-functions-library-fileset).
