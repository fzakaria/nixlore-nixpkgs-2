From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airflow: init at 3.3.5
Date: Fri, 07 Jul 2023 13:40:29 +0000
Message-ID: <242064.patch.a600aa9680fb@nixpkgs.nixlore.dev>
In-Reply-To: <242064@nixpkgs.nixlore.dev>
References: <242064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242064/commits/a600aa9680fbccd82b009a37bdf3ba6827a6cdef
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/airflow/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/video/airflow/default.nix

diff --git a/pkgs/applications/video/airflow/default.nix b/pkgs/applications/video/airflow/default.nix
new file mode 100644
index 000000000000..8bd2aaafc4c4
--- /dev/null
+++ b/pkgs/applications/video/airflow/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "airflow";
+  version = "3.3.5";
+
+  src = fetchurl {
+    url = "https://cdn.downloads.iocave.net/Airflow/Airflow%20${finalAttrs.version}.zip";
+    sha256 = "0nr7023x81v8k71nm1a169a83qllcqvzs525h8vha9cvh2s0q64f";
+  };
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    unzip -d $out/Applications $src
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Watch videos on Chromecast, Apple TV and AirPlay 2 enabled TVs";
+    homepage = "https://airflow.app";
+    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..c05acf234434 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20029,6 +20029,8 @@ with pkgs;
 
   aften = callPackage ../development/libraries/aften { };
 
+  airflow = callPackage ../applications/video/airflow { };
+
   alure = callPackage ../development/libraries/alure { };
 
   alure2 = callPackage ../development/libraries/alure2 { };
