From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forklift: init at 3.5.8
Date: Fri, 07 Jul 2023 12:16:40 +0000
Message-ID: <242052.patch.f3bca892d451@nixpkgs.nixlore.dev>
In-Reply-To: <242052@nixpkgs.nixlore.dev>
References: <242052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242052/commits/f3bca892d451840a03bd86978c7e3dc8fc4e3663
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/forklift/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/file-managers/forklift/default.nix

diff --git a/pkgs/applications/file-managers/forklift/default.nix b/pkgs/applications/file-managers/forklift/default.nix
new file mode 100644
index 000000000000..924ce9395e21
--- /dev/null
+++ b/pkgs/applications/file-managers/forklift/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "forklift";
+  version = "3.5.8";
+
+  src = fetchurl {
+    url = "https://download.binarynights.com/ForkLift${finalAttrs.version}.zip";
+    sha256 = "01sjrhslvyjyljnqxgd855w8q1c03hxggkh101q6xss5h0mllz0d";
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
+    description = "Dual pane file manager and file transfer client for macOS";
+    homepage = "https://binarynights.com";
+    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..c5eaf2da31a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2669,6 +2669,8 @@ with pkgs;
 
   felix-fm = callPackage ../applications/file-managers/felix-fm { };
 
+  forklift = callPackage ../applications/file-managers/forklift { };
+
   joshuto = callPackage ../applications/file-managers/joshuto { };
 
   krusader = libsForQt5.callPackage ../applications/file-managers/krusader { };
