From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdexExtractor: init at 0.6.0
Date: Mon, 20 Sep 2021 13:22:43 +0000
Message-ID: <138704.patch.3cb6cc6cf6fe@nixpkgs.nixlore.dev>
In-Reply-To: <138704@nixpkgs.nixlore.dev>
References: <138704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138704/commits/3cb6cc6cf6fe9669f07cb43651152b0a9a7c4286
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/vdexExtractor/default.nix           | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/tools/vdexExtractor/default.nix

diff --git a/pkgs/development/tools/vdexExtractor/default.nix b/pkgs/development/tools/vdexExtractor/default.nix
new file mode 100644
index 000000000000..5f77011314d1
--- /dev/null
+++ b/pkgs/development/tools/vdexExtractor/default.nix
@@ -0,0 +1,52 @@
+{ lib, fetchFromGitHub, stdenv, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "vdexExtractor";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "anestisb";
+    repo = "vdexExtractor";
+    rev = version;
+    sha256 = "sha256-dSzNK1dvllmY9HcA7u0tbhDM8tY/I6GqzgAJ56mB5vE=";
+  };
+
+  # No tests
+  doCheck = false;
+
+  postPatch = ''
+    patchShebangs make.sh
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./make.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D bin/vdexExtractor $out/bin/vdexExtractor
+
+    runHook postInstall
+  '';
+
+  buildInputs = [
+    zlib
+  ];
+
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-error=stringop-truncation"
+  ];
+
+  meta = with lib; {
+    description = "Tool to decompile & extract Android Dex bytecode from Vdex files";
+    homepage = "https://github.com/anestisb/vdexExtractor";
+    license = with licenses; [ asl20 ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ambroisie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eecc50b96c10..f3d87460086c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12114,6 +12114,8 @@ with pkgs;
 
   vcstool = callPackage ../development/tools/vcstool { };
 
+  vdexExtractor = callPackage ../development/tools/vdexExtractor { };
+
   verco = callPackage ../applications/version-management/verco { };
 
   verible = callPackage ../development/tools/verible { };
