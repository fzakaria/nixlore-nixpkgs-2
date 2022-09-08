From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] dotnet: add canonicalize-nupkg
Date: Thu, 08 Sep 2022 13:05:50 +0000
Message-ID: <190330.patch.758b3dd28c44@nixpkgs.nixlore.dev>
In-Reply-To: <190330@nixpkgs.nixlore.dev>
References: <190330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190330/commits/758b3dd28c44f14829e95f7aa2f991b44d1bc05a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../canonicalize-nupkg/canonicalize-nupkg.sh  | 24 +++++++++++++++++
 .../dotnet/canonicalize-nupkg/default.nix     | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/build-support/dotnet/canonicalize-nupkg/canonicalize-nupkg.sh
 create mode 100644 pkgs/build-support/dotnet/canonicalize-nupkg/default.nix

diff --git a/pkgs/build-support/dotnet/canonicalize-nupkg/canonicalize-nupkg.sh b/pkgs/build-support/dotnet/canonicalize-nupkg/canonicalize-nupkg.sh
new file mode 100644
index 000000000000..8b2a5cb9d567
--- /dev/null
+++ b/pkgs/build-support/dotnet/canonicalize-nupkg/canonicalize-nupkg.sh
@@ -0,0 +1,24 @@
+#!@runtimeShell@
+
+set -euo pipefail
+
+export PATH="@binPath@"
+
+if [ $# -ne 2 ]; then
+    >&2 echo "Usage: $0 input.nupkg output.nupkg"
+    exit 1
+fi
+
+input=$(realpath "$1")
+output=$(realpath "$2")
+
+tmp=$(realpath "$(mktemp -td canonicalize-nupkg.XXXXXX)")
+trap "rm -r $tmp" EXIT
+
+cd "$tmp"
+unzip -qq "$input"
+chmod -R +rw .
+rm -f .signature.p7s
+# Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
+find -exec touch -t 198001010000.00 {} +
+zip -qroX "$output" .
diff --git a/pkgs/build-support/dotnet/canonicalize-nupkg/default.nix b/pkgs/build-support/dotnet/canonicalize-nupkg/default.nix
new file mode 100644
index 000000000000..30559ad34e01
--- /dev/null
+++ b/pkgs/build-support/dotnet/canonicalize-nupkg/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, runCommandLocal
+, runtimeShell
+, substituteAll
+, coreutils
+, findutils
+, unzip
+, zip
+}:
+
+runCommandLocal "canonicalize-nupkg" {
+  script = substituteAll {
+    src = ./canonicalize-nupkg.sh;
+    inherit runtimeShell;
+
+    binPath = lib.makeBinPath [
+      coreutils
+      findutils
+      unzip
+      zip
+    ];
+  };
+
+  meta.description = "Create a canonical version of a nupkgs, so it can be downloaded from any source";
+} ''
+  install -Dm755 $script $out/bin/canonicalize-nupkg
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a09bb50c797..ec177e97af16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -641,6 +641,7 @@ with pkgs;
 
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
+  canonicalize-nupkg = callPackage ../build-support/dotnet/canonicalize-nupkg { };
   mkNugetSource = callPackage ../build-support/dotnet/make-nuget-source { };
   mkNugetDeps = callPackage ../build-support/dotnet/make-nuget-deps { };
 
