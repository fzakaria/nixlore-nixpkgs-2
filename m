From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cinnabar: 0.5.11 -> 0.6.0
Date: Sat, 01 Apr 2023 21:48:26 +0000
Message-ID: <224278.patch.8b3012cc0d92@nixpkgs.nixlore.dev>
In-Reply-To: <224278@nixpkgs.nixlore.dev>
References: <224278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224278/commits/8b3012cc0d9284b0e28b16b4240f7ac76367460a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-cinnabar/default.nix                  | 44 ++++++++-----------
 1 file changed, 19 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/version-management/git-cinnabar/default.nix b/pkgs/applications/version-management/git-cinnabar/default.nix
index 42a22f486623..18d4d58fd6a8 100644
--- a/pkgs/applications/version-management/git-cinnabar/default.nix
+++ b/pkgs/applications/version-management/git-cinnabar/default.nix
@@ -1,46 +1,40 @@
-{ stdenv, lib, fetchFromGitHub, autoconf, makeWrapper
-, curl, libiconv, mercurial, zlib
-, CoreServices
+{ stdenv, lib, fetchFromGitHub, pkg-config, rustPlatform
+, bzip2, curl, zlib, zstd, libiconv, CoreServices
 }:
 
-let
-  python3 = mercurial.python;
-in
-
 stdenv.mkDerivation rec {
   pname = "git-cinnabar";
-  version = "0.5.11";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "glandium";
     repo = "git-cinnabar";
     rev = version;
-    sha256 = "sha256-64ofKGeHwCqiZHOA6MrYrN2eV/qqClcjerDuSqsjKDg=";
+    sha256 = "IV7K/49IN2HMek247GWr5ybZRozHsnCm8RItC9sqFXc=";
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ autoconf makeWrapper ];
-  buildInputs = [ curl zlib ] ++ lib.optionals stdenv.isDarwin [ libiconv CoreServices ];
+  nativeBuildInputs = [
+    pkg-config rustPlatform.cargoSetupHook rustPlatform.rust.cargo
+  ];
+
+  buildInputs = [ bzip2 curl zlib zstd ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv CoreServices ];
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    sha256 = "YWhGAp64GAlySgUvDrD6qaNlc09swe1xCkvEpFR1ytg=";
+  };
 
-  # Ignore submodule status failing due to no git in environment.
-  makeFlags = [ "SUBMODULE_STATUS=yes" ];
+  ZSTD_SYS_USE_PKG_CONFIG = true;
 
   enableParallelBuilding = true;
 
   installPhase = ''
     runHook preInstall
-
-    mkdir -p $out/bin $out/libexec
-    install git-cinnabar-helper $out/bin
-    install git-cinnabar git-remote-hg $out/libexec
-    cp -r cinnabar mercurial $out/libexec
-
-    for pythonBin in git-cinnabar git-remote-hg; do
-        makeWrapper $out/libexec/$pythonBin $out/bin/$pythonBin \
-            --prefix PATH : ${lib.getBin python3}/bin \
-            --set PYTHONPATH ${mercurial}/${python3.sitePackages}
-    done
-
+    mkdir -p $out/bin
+    install -v target/release/git-cinnabar $out/bin
+    ln -sv git-cinnabar $out/bin/git-remote-hg
     runHook postInstall
   '';
 
