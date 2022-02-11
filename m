From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fetchNuGet: move to pkgs/build-support/dotnet
Date: Fri, 11 Feb 2022 15:48:54 +0000
Message-ID: <159275.patch.b2b29319def2@nixpkgs.nixlore.dev>
In-Reply-To: <159275@nixpkgs.nixlore.dev>
References: <159275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159275/commits/b2b29319def269c0e542c6e4b080ff0c0a127522
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/fetchnuget/default.nix             | 43 +++++++++++++++++++
 pkgs/build-support/fetchnuget/default.nix     | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/build-support/dotnet/fetchnuget/default.nix
 delete mode 100644 pkgs/build-support/fetchnuget/default.nix

diff --git a/pkgs/build-support/dotnet/fetchnuget/default.nix b/pkgs/build-support/dotnet/fetchnuget/default.nix
new file mode 100644
index 000000000000..061da746cead
--- /dev/null
+++ b/pkgs/build-support/dotnet/fetchnuget/default.nix
@@ -0,0 +1,43 @@
+{ fetchurl, buildDotnetPackage, unzip }:
+
+attrs @
+{ pname
+, version
+, url ? "https://www.nuget.org/api/v2/package/${pname}/${version}"
+, sha256 ? ""
+, md5 ? ""
+, ...
+}:
+if md5 != "" then
+  throw "fetchnuget does not support md5 anymore, please use sha256"
+else
+  buildDotnetPackage ({
+    src = fetchurl {
+      inherit url sha256;
+      name = "${pname}.${version}.zip";
+    };
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [ unzip ];
+
+    dontBuild = true;
+
+    preInstall = ''
+      function traverseRename () {
+        for e in *
+        do
+          t="$(echo "$e" | sed -e "s/%20/\ /g" -e "s/%2B/+/g")"
+          [ "$t" != "$e" ] && mv -vn "$e" "$t"
+          if [ -d "$t" ]
+          then
+            cd "$t"
+            traverseRename
+            cd ..
+          fi
+        done
+      }
+
+      traverseRename
+   '';
+  } // attrs)
diff --git a/pkgs/build-support/fetchnuget/default.nix b/pkgs/build-support/fetchnuget/default.nix
deleted file mode 100644
index 061da746cead..000000000000
--- a/pkgs/build-support/fetchnuget/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ fetchurl, buildDotnetPackage, unzip }:
-
-attrs @
-{ pname
-, version
-, url ? "https://www.nuget.org/api/v2/package/${pname}/${version}"
-, sha256 ? ""
-, md5 ? ""
-, ...
-}:
-if md5 != "" then
-  throw "fetchnuget does not support md5 anymore, please use sha256"
-else
-  buildDotnetPackage ({
-    src = fetchurl {
-      inherit url sha256;
-      name = "${pname}.${version}.zip";
-    };
-
-    sourceRoot = ".";
-
-    nativeBuildInputs = [ unzip ];
-
-    dontBuild = true;
-
-    preInstall = ''
-      function traverseRename () {
-        for e in *
-        do
-          t="$(echo "$e" | sed -e "s/%20/\ /g" -e "s/%2B/+/g")"
-          [ "$t" != "$e" ] && mv -vn "$e" "$t"
-          if [ -d "$t" ]
-          then
-            cd "$t"
-            traverseRename
-            cd ..
-          fi
-        done
-      }
-
-      traverseRename
-   '';
-  } // attrs)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd2c060002e4..112ae55ab8ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -655,7 +655,7 @@ with pkgs;
 
   fetchFromRepoOrCz = callPackage ../build-support/fetchrepoorcz {};
 
-  fetchNuGet = callPackage ../build-support/fetchnuget { };
+  fetchNuGet = callPackage ../build-support/dotnet/fetchnuget { };
   buildDotnetPackage = callPackage ../build-support/dotnet/build-dotnet-package { };
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/nuget-to-nix { };
