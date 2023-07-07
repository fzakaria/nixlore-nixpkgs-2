From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sim-daltonism: init at 2.0.5
Date: Fri, 07 Jul 2023 10:38:43 +0000
Message-ID: <242034.patch.33613a4240f4@nixpkgs.nixlore.dev>
In-Reply-To: <242034@nixpkgs.nixlore.dev>
References: <242034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242034/commits/33613a4240f4834e2ae1e9201b97bdcc6d55d263
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/sim-daltonism/default.nix   | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/accessibility/sim-daltonism/default.nix

diff --git a/pkgs/applications/accessibility/sim-daltonism/default.nix b/pkgs/applications/accessibility/sim-daltonism/default.nix
new file mode 100644
index 000000000000..37eaa9ecc68d
--- /dev/null
+++ b/pkgs/applications/accessibility/sim-daltonism/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sim-daltonism";
+  version = "2.0.5";
+
+  src = fetchurl {
+    url = "https://littoral.michelf.ca/apps/sim-daltonism/sim-daltonism-${finalAttrs.version}.zip";
+    sha256 = "0wnsnv65y25imkffmcfk8rwld2a7dcg4zwqa9afb5ffpph7sm57h";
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
+    description = "Color blindness simulator for Mac";
+    homepage = "https://michelf.ca/projects/mac/sim-daltonism";
+    license = licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = [ "x86_64-darwin" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..9ba16242434c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5987,6 +5987,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  sim-daltonism = callPackage ../applications/accessibility/sim-daltonism { };
+
   simdjson = callPackage ../development/libraries/simdjson { };
 
   shisho = callPackage ../tools/security/shisho { };
