From: "Kritnich" <kritnich@kritni.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchSteamDepot: init
Date: Sat, 01 Jan 2022 02:53:48 +0000
Message-ID: <153023.patch.1aa7d8ddeae2@nixpkgs.nixlore.dev>
In-Reply-To: <153023@nixpkgs.nixlore.dev>
References: <153023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153023/commits/1aa7d8ddeae2911bbc9e03c82e8a70643b3f223b
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/fetchsteamdepot/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/build-support/fetchsteamdepot/default.nix

diff --git a/pkgs/build-support/fetchsteamdepot/default.nix b/pkgs/build-support/fetchsteamdepot/default.nix
new file mode 100644
index 000000000000..af867a6c94f6
--- /dev/null
+++ b/pkgs/build-support/fetchsteamdepot/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, runCommand
+, writeText
+, cacert
+, depotdownloader }:
+
+{ name, appId, depotId, manifestId, branch ? null, sha256, fileList ? [] }:
+
+let fileListFile = writeText "steam-filelist-${name}.txt" (builtins.concatStringsSep "\n" fileList);
+in with lib; runCommand "${name}-src" {
+  buildInputs = [ cacert depotdownloader ];
+  inherit appId depotId manifestId;
+  outputHashAlgo = "sha256";
+  outputHash = sha256;
+  outputHashMode = "recursive";
+} ''
+  HOME=$TMPDIR DepotDownloader -app "$appId" -depot "$depotId" -manifest "$manifestId" \
+    ${optionalString (fileList != []) "-filelist \"${fileListFile}\""} \
+    ${optionalString (branch != null) "-branch \"${branch}\""} -dir "$out"
+  rm -r "$out/.DepotDownloader"
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76227e75600a..c49daf22739b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -503,6 +503,8 @@ with pkgs;
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
+  fetchSteamDepot = callPackage ../build-support/fetchsteamdepot { };
+
   inherit (callPackage ../build-support/node/fetch-yarn-deps { })
     prefetch-yarn-deps
     fetchYarnDeps;
