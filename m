From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qaic: init at 01.00.51
Date: Sat, 12 Dec 2026 21:23:21 +0000
Message-ID: <601539.patch.461a17adcc47@nixpkgs.nixlore.dev>
In-Reply-To: <601539@nixpkgs.nixlore.dev>
References: <601539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601539/commits/461a17adcc47cd65db41e0b0c0873a92a0555fbb
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qa/qaic/package.nix | 81 ++++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/qa/qaic/package.nix

diff --git a/pkgs/by-name/qa/qaic/package.nix b/pkgs/by-name/qa/qaic/package.nix
new file mode 100644
index 000000000000..fd97e6add5d6
--- /dev/null
+++ b/pkgs/by-name/qa/qaic/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  haskell,
+  writeText,
+}:
+
+let
+  haskellPackages = haskell.packages.ghc9103;
+  src = fetchFromGitHub {
+    owner = "qualcomm";
+    repo = "QAIC";
+    rev = "a66a0019fb488abae955bbc9b3a9de3dc15962d0";
+    hash = "sha256-L8XWR4mZaokiIFrpEXILvlFLjSYlZNszHjJBjYNbyw8=";
+  };
+in
+haskellPackages.mkDerivation {
+  pname = "qaic";
+  version = "01.00.51";
+
+  inherit src;
+
+  sourceRoot = "${src.name}/src";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  isLibrary = false;
+  isExecutable = true;
+  doHaddock = false;
+
+  executableHaskellDepends = with haskellPackages; [
+    array
+    base
+    binary
+    bytestring
+    containers
+    directory
+    filepath
+    mtl
+    parsec
+    pretty
+    process
+    syb
+    text
+    transformers
+  ];
+
+  preBuild = ''
+    cat ${writeText "qaic-version-info.hs" ''
+      gitcommit :: String
+      gitcommit = "${src.rev}"
+      ghcVersion :: String
+      ghcVersion = "${haskellPackages.ghc.version}"
+      cabalVersion :: String
+      cabalVersion = "cabal-install not used"
+      platform :: String
+      platform = "${stdenv.buildPlatform.system}"
+    ''} >> Compiler/Version.hs
+
+    ghc -dynamic -O2 -outputdir build/file2hs -o file2hs-tool file2hs/file2hs.hs
+    for name in Stub Skel CStub Env Allocator Wstring Slim; do
+      ./file2hs-tool "Language.SO.$name" source \
+        < "Language/SO/$name.c" > "Language/SO/$name.hs"
+    done
+  '';
+
+  postInstall = ''
+    install -Dm644 ../LICENSE.txt $out/share/licenses/qaic/LICENSE.txt
+    mkdir -p $out/share/qaic
+    cp -r ../inc $out/share/qaic/idl
+  '';
+
+  description = "Qualcomm IDL compiler for FastRPC stubs and DSP skeletons";
+  homepage = "https://github.com/qualcomm/QAIC";
+  license = lib.licenses.bsd3Clear;
+  mainProgram = "qaic";
+  maintainers = with lib.maintainers; [ dmfrpro ];
+  platforms = lib.platforms.unix;
+}
