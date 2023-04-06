From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages_11_8: un-break after migrating to autoPatchelfHook
Date: Thu, 06 Apr 2023 11:47:12 +0000
Message-ID: <224986.patch.b100b0a1cc11@nixpkgs.nixlore.dev>
In-Reply-To: <224986@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986/commits/b100b0a1cc11146a8354ddb8064861afc2c7a659
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/common.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index 94dd8259c7c7..02eda05de80d 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -78,7 +78,7 @@ backendStdenv.mkDerivation rec {
     autoAddOpenGLRunpathHook
   ] ++ lib.optionals (lib.versionOlder version "11") [
     libsForQt5.wrapQtAppsHook
-  ] ++ lib.optionals (lib.versions.major version == "12") [
+  ] ++ lib.optionals (lib.versionAtLeast version "11.8") [
     qt6Packages.wrapQtAppsHook
   ];
   buildInputs = lib.optionals (lib.versionOlder version "11") [
@@ -121,7 +121,7 @@ backendStdenv.mkDerivation rec {
     unixODBC
     alsa-lib
     wayland
-  ] ++ lib.optionals (lib.versions.major version == "12") [
+  ] ++ lib.optionals (lib.versionAtLeast version "11.8") [
     (lib.getLib libtiff)
     qt6Packages.qtwayland
     rdma-core
@@ -220,8 +220,8 @@ backendStdenv.mkDerivation rec {
       mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
       mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64
     ''}
-      ${lib.optionalString (lib.versions.major version == "12")
-      # error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/ivw2ss2ppafxww0f935dvqij5xkgvczz-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so
+      ${lib.optionalString (lib.versionAtLeast version "11.8")
+      # error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/.......-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so
       # we only ship libtiff.so.6, so let's use qt plugins built by Nix.
       # TODO: don't copy, come up with a symlink-based "merge"
     ''
