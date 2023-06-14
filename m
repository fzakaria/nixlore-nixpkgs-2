From: "boozedog" <code@booze.dog>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] degrib: init at 2.25
Date: Wed, 14 Jun 2023 09:22:22 +0000
Message-ID: <237714.patch.787f64dbbc3a@nixpkgs.nixlore.dev>
In-Reply-To: <237714@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714/commits/787f64dbbc3a8dc340094fcd082b4d8d1f692254
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: boozedog <code@booze.dog>
---
 .../science/misc/degrib/default.nix           | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/science/misc/degrib/default.nix

diff --git a/pkgs/applications/science/misc/degrib/default.nix b/pkgs/applications/science/misc/degrib/default.nix
new file mode 100644
index 000000000000..78b54d1d83c4
--- /dev/null
+++ b/pkgs/applications/science/misc/degrib/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, zlib
+, tcl
+, tcltls
+, tk
+, fetchzip
+}:
+
+stdenv.mkDerivation {
+  pname = "degrib";
+  version = "2.25";
+
+  src = fetchzip {
+    url = "https://lamp.mdl.nws.noaa.gov/lamp/Data/degrib/download/archive/degrib-20200921.tar.gz";
+    sha256 = "1md33zbp3bs85d0v2i77zyq4clabhzqpwg17jy9rnyn40dc1kjc7";
+  };
+
+  buildInputs = [
+    tcl
+    tcltls
+    tk
+  ];
+
+  # https://gis.stackexchange.com/questions/45259/how-to-compile-degrib-on-ubuntu-12-04-lts
+  patchPhase = ''
+    runHook prePatch
+    cd src
+    cp --no-preserve=mode ${zlib.static}/lib/libz.a zlib
+    mkdir -p ../bin
+    runHook postPatch
+  '';
+
+  hardeningDisable = [ "format" ];
+
+  # There seems to be no way to override the install prefix due to hardcoded paths
+  postInstall = ''
+    mv ../bin $out
+  '';
+
+  meta = with lib; {
+    description = "Decode NDFD (and other) GRIB2 files";
+    homepage = "https://vlab.noaa.gov/web/mdl/degrib-download";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ boozedog matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e6233ca454b..4fc5727d6de6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -541,6 +541,8 @@ with pkgs;
 
   dec-decode = callPackage ../development/tools/dec-decode { };
 
+  degrib = callPackage ../applications/science/misc/degrib { };
+
   dsq = callPackage ../tools/misc/dsq { };
 
   dtv-scan-tables = callPackage ../data/misc/dtv-scan-tables { };
