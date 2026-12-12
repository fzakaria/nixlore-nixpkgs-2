From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qaic: init at 01.00.51
Date: Sat, 12 Dec 2026 21:23:20 +0000
Message-ID: <601539.patch.dca73444f708@nixpkgs.nixlore.dev>
In-Reply-To: <601539@nixpkgs.nixlore.dev>
References: <601539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601539/commits/dca73444f708f8cad9217ed25cdbd4b534415283
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qa/qaic/package.nix | 78 ++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/qa/qaic/package.nix

diff --git a/pkgs/by-name/qa/qaic/package.nix b/pkgs/by-name/qa/qaic/package.nix
new file mode 100644
index 000000000000..4447267afcb2
--- /dev/null
+++ b/pkgs/by-name/qa/qaic/package.nix
@@ -0,0 +1,78 @@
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
+  platforms = with lib.platforms; [ linux darwin ];
+}
