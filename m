From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: use chroot instead of bubblewrap
Date: Tue, 23 May 2023 12:39:14 +0000
Message-ID: <233614.patch.255af602eaca@nixpkgs.nixlore.dev>
In-Reply-To: <233614@nixpkgs.nixlore.dev>
References: <233614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233614/commits/255af602eacad1e6129f77ea6967e8c4858fbbc8
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/conda/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/conda/default.nix b/pkgs/tools/package-management/conda/default.nix
index b20165a07861..a54ceacf70b4 100644
--- a/pkgs/tools/package-management/conda/default.nix
+++ b/pkgs/tools/package-management/conda/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , runCommand
 , makeWrapper
-, buildFHSEnv
+, buildFHSEnvChroot
 , libselinux
 , libarchive
 , libGL
@@ -36,7 +36,7 @@ let
       url = "https://repo.continuum.io/miniconda/Miniconda3-py39_${version}-Linux-x86_64.sh";
       sha256 = "sha256-TunDqlMynNemO0mHfAurtJsZt+WvKYB7eTp2vbHTYrQ=";
   };
-  conda = (
+  conda =
     let
       libPath = lib.makeLibraryPath [
         zlib # libz.so.1
@@ -61,9 +61,9 @@ let
             --add-flags "-p ${installationPath}" \
             --add-flags "-b"                     \
             --prefix "LD_LIBRARY_PATH" : "${libPath}"
-        '');
+        '';
 in
-  buildFHSEnv {
+  buildFHSEnvChroot {
     name = "conda-shell";
     targetPkgs = pkgs: (builtins.concatLists [ [ conda ] condaDeps extraPkgs]);
     profile = ''
