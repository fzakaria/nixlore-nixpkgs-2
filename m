From: "MGlolenstine" <mglolenstine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fermyon-spin: init at 1.2.1
Date: Tue, 09 May 2023 16:10:49 +0000
Message-ID: <230900.patch.4e55ebd4e564@nixpkgs.nixlore.dev>
In-Reply-To: <230900@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900/commits/4e55ebd4e564ce6510fb8f660ae146c6f9a39321
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/fermyon-spin/default.nix            | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/tools/fermyon-spin/default.nix

diff --git a/pkgs/development/tools/fermyon-spin/default.nix b/pkgs/development/tools/fermyon-spin/default.nix
new file mode 100644
index 000000000000..0c5adb141648
--- /dev/null
+++ b/pkgs/development/tools/fermyon-spin/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchzip
+, autoPatchelfHook
+, gcc-unwrapped
+, zlib
+}:
+
+let
+  system = stdenv.hostPlatform.system;
+
+  platform = {
+    x86_64-linux = "linux-amd64";
+    aarch64-linux = "linux-aarch64";
+    x86_64-darwin = "macos-amd64";
+    aarch64-darwin = "macos-aarch64";
+  }.${system} or (throw "Unsupported system: ${system}");
+
+  packageHash = {
+    x86_64-linux = "sha256-Fp1h1X5UFOHLqgaAcXXl3oSioCMVLJLaOURHd3uu8sA=";
+    aarch64-linux = "sha256-F6/h98qZvzImuxPOMYr1cGWBjr1qWGvoYztvZzw2GRg=";
+    x86_64-darwin = "sha256-WegiHPHi9Qw4PPTEB2a9AdIgMlyOzzSpTRdJH43IEjM=";
+    aarch64-darwin = "sha256-BJER3Fp4AItqtLNYh6pH/tNB98H3iTARr3fKyTXGcP8=";
+  }.${system} or (throw "Unsupported system: ${system}");
+
+in stdenv.mkDerivation rec {
+  pname = "fermyon-spin";
+  version = "1.2.1";
+
+  src = fetchzip {
+    url = "https://github.com/fermyon/spin/releases/download/v${version}/spin-v${version}-${platform}.tar.gz";
+    stripRoot = false;
+    sha256 = packageHash;
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    gcc-unwrapped.lib
+    zlib
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/* $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Framework for building, deploying, and running fast, secure, and composable cloud microservices with WebAssembly.";
+    homepage = "https://github.com/fermyon/spin";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ mglolenstine ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 679e3b4beb42..ad549438e90b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7528,6 +7528,8 @@ with pkgs;
 
   feedgnuplot = callPackage ../tools/graphics/feedgnuplot { };
 
+  fermyon-spin = callPackage ../development/tools/fermyon-spin { };
+
   fbcat = callPackage ../tools/misc/fbcat { };
 
   fbv = callPackage ../tools/graphics/fbv { };
