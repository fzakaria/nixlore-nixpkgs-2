From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl-compositor: init at unstable-2021-11-10
Date: Fri, 24 Mar 2023 10:21:11 +0000
Message-ID: <222877.patch.722d963ef287@nixpkgs.nixlore.dev>
In-Reply-To: <222877@nixpkgs.nixlore.dev>
References: <222877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222877/commits/722d963ef287f2469133f6677b0d3e25ae4e2ede
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/owl/default.nix           |  87 ++++++++++++++++++
 .../window-managers/owl/mac/MainMenu.nib      | Bin 0 -> 6088 bytes
 .../owl/mac/OwlPreferences.nib                | Bin 0 -> 2806 bytes
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 89 insertions(+)
 create mode 100644 pkgs/applications/window-managers/owl/default.nix
 create mode 100644 pkgs/applications/window-managers/owl/mac/MainMenu.nib
 create mode 100644 pkgs/applications/window-managers/owl/mac/OwlPreferences.nib

diff --git a/pkgs/applications/window-managers/owl/default.nix b/pkgs/applications/window-managers/owl/default.nix
new file mode 100644
index 000000000000..ac42c38e7aaa
--- /dev/null
+++ b/pkgs/applications/window-managers/owl/default.nix
@@ -0,0 +1,87 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gnustep
+, libxkbcommon
+, makeWrapper
+, wayland
+, wayland-scanner
+, darwin
+}:
+
+assert wayland.withLibraries;
+
+let
+  mkDerivation = if stdenv.isDarwin then stdenv.mkDerivation else gnustep.gsmakeDerivation;
+in
+mkDerivation {
+  pname = "owl";
+  version = "unstable-2021-11-10";
+
+  src = fetchFromGitHub {
+    owner = "owl-compositor";
+    repo = "owl";
+    rev = "91abf02613cd2ddb97be58b5b6703240320233a0";
+    hash = "sha256-a+TznasOVEzSNrs66/y91AeMRDEfyd+WO5mO811hLj0=";
+  };
+
+  # use pregenerated nib files because generating them requires Xcode
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    sed -i "/ibtool/d" configure
+    mkdir -p build/Owl.app/Contents/Resources/English.lproj
+    cp ${./mac/MainMenu.nib} build/Owl.app/Contents/Resources/English.lproj/MainMenu.nib
+    cp ${./mac/OwlPreferences.nib} build/Owl.app/Contents/Resources/English.lproj/OwlPreferences.nib
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    wayland-scanner
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.DarwinTools
+    darwin.bootstrap_cmds
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    gnustep.make
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    wayland
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Cocoa
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    gnustep.back
+    gnustep.base
+    gnustep.gui
+  ];
+
+  preConfigure = ''
+    mkdir -p build
+    cd build
+  '';
+
+  configureScript = "../configure";
+
+  # error: "Your gnustep-base was configured for the objc-nonfragile-abi but you are not using it now."
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.isDarwin) "-fobjc-runtime=gnustep-2.0";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{Applications,bin}
+    mv Owl.app $out/Applications
+    makeWrapper $out/{Applications/Owl.app${lib.optionalString stdenv.isDarwin "/Contents/MacOS"},bin}/Owl
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A portable Wayland compositor in Objective-C";
+    homepage = "https://github.com/owl-compositor/owl";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.unix;
+    mainProgram = "Owl";
+  };
+}
diff --git a/pkgs/applications/window-managers/owl/mac/MainMenu.nib b/pkgs/applications/window-managers/owl/mac/MainMenu.nib
new file mode 100644
index 0000000000000000000000000000000000000000..ea5c6f8fe3a0da7bc038a401799278b12a3ea0af
GIT binary patch
literal 6088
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

literal 0
HcmV?d00001

diff --git a/pkgs/applications/window-managers/owl/mac/OwlPreferences.nib b/pkgs/applications/window-managers/owl/mac/OwlPreferences.nib
new file mode 100644
index 0000000000000000000000000000000000000000..14f187d144e5891f824e003a26d97694b181303f
GIT binary patch
literal 2806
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
HY7qkf5!cJA

literal 0
HcmV?d00001

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16b61506effb..2f8dc8938c15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30643,6 +30643,8 @@ with pkgs;
 
   offpunk = callPackage ../applications/networking/browsers/offpunk { };
 
+  owl-compositor = callPackage ../applications/window-managers/owl { };
+
   p2pool = callPackage ../applications/misc/p2pool { };
 
   pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
