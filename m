From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nuget-to-nix: move to pkgs/build-support/dotnet
Date: Fri, 11 Feb 2022 15:48:55 +0000
Message-ID: <159275.patch.1878b7b1b2fd@nixpkgs.nixlore.dev>
In-Reply-To: <159275@nixpkgs.nixlore.dev>
References: <159275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159275/commits/1878b7b1b2fd3186e48511ba3a0ea8e3574664fc
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/nuget-to-nix/default.nix           |  5 ++++
 .../dotnet/nuget-to-nix/nuget-to-nix.sh       | 23 +++++++++++++++++++
 pkgs/build-support/nuget-to-nix/default.nix   |  5 ----
 .../nuget-to-nix/nuget-to-nix.sh              | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 29 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/build-support/dotnet/nuget-to-nix/default.nix
 create mode 100755 pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
 delete mode 100644 pkgs/build-support/nuget-to-nix/default.nix
 delete mode 100755 pkgs/build-support/nuget-to-nix/nuget-to-nix.sh

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
new file mode 100644
index 000000000000..a5fc4e209cd2
--- /dev/null
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -0,0 +1,5 @@
+{ runCommand }:
+
+runCommand "nuget-to-nix" { preferLocalBuild = true; } ''
+  install -D -m755 ${./nuget-to-nix.sh} $out/bin/nuget-to-nix
+''
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
new file mode 100755
index 000000000000..55a499370181
--- /dev/null
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env bash
+
+set -euo pipefail
+
+if [ $# -eq 0 ]; then
+  >&2 echo "Usage: $0 [packages directory] > deps.nix"
+  exit 1
+fi
+
+pkgs=$1
+
+echo "{ fetchNuGet }: ["
+
+while read pkg_spec; do
+  { read pkg_name; read pkg_version; } < <(
+    # Build version part should be ignored: `3.0.0-beta2.20059.3+77df2220` -> `3.0.0-beta2.20059.3`
+    sed -nE 's/.*<id>([^<]*).*/\1/p; s/.*<version>([^<+]*).*/\1/p' "$pkg_spec")
+  pkg_sha256="$(nix-hash --type sha256 --flat --base32 "$(dirname "$pkg_spec")"/*.nupkg)"
+
+  echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; })"
+done < <(find $1 -name '*.nuspec' | sort)
+
+echo "]"
diff --git a/pkgs/build-support/nuget-to-nix/default.nix b/pkgs/build-support/nuget-to-nix/default.nix
deleted file mode 100644
index a5fc4e209cd2..000000000000
--- a/pkgs/build-support/nuget-to-nix/default.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ runCommand }:
-
-runCommand "nuget-to-nix" { preferLocalBuild = true; } ''
-  install -D -m755 ${./nuget-to-nix.sh} $out/bin/nuget-to-nix
-''
diff --git a/pkgs/build-support/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/nuget-to-nix/nuget-to-nix.sh
deleted file mode 100755
index 55a499370181..000000000000
--- a/pkgs/build-support/nuget-to-nix/nuget-to-nix.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env bash
-
-set -euo pipefail
-
-if [ $# -eq 0 ]; then
-  >&2 echo "Usage: $0 [packages directory] > deps.nix"
-  exit 1
-fi
-
-pkgs=$1
-
-echo "{ fetchNuGet }: ["
-
-while read pkg_spec; do
-  { read pkg_name; read pkg_version; } < <(
-    # Build version part should be ignored: `3.0.0-beta2.20059.3+77df2220` -> `3.0.0-beta2.20059.3`
-    sed -nE 's/.*<id>([^<]*).*/\1/p; s/.*<version>([^<+]*).*/\1/p' "$pkg_spec")
-  pkg_sha256="$(nix-hash --type sha256 --flat --base32 "$(dirname "$pkg_spec")"/*.nupkg)"
-
-  echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; })"
-done < <(find $1 -name '*.nuspec' | sort)
-
-echo "]"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 112ae55ab8ba..33d15f50dac6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -658,7 +658,7 @@ with pkgs;
   fetchNuGet = callPackage ../build-support/dotnet/fetchnuget { };
   buildDotnetPackage = callPackage ../build-support/dotnet/build-dotnet-package { };
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
-  nuget-to-nix = callPackage ../build-support/nuget-to-nix { };
+  nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
