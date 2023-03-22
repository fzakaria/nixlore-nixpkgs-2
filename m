From: "StepBroBD" <Hi@StepBroBD.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide-bin: init at 0.10.3
Date: Wed, 22 Mar 2023 01:39:05 +0000
Message-ID: <222451.patch.67d41af8772a@nixpkgs.nixlore.dev>
In-Reply-To: <222451@nixpkgs.nixlore.dev>
References: <222451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222451/commits/67d41af8772a6e3d6f016c58c1b432d926897edd
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/neovide/bin.nix            | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/editors/neovim/neovide/bin.nix

diff --git a/pkgs/applications/editors/neovim/neovide/bin.nix b/pkgs/applications/editors/neovim/neovide/bin.nix
new file mode 100644
index 000000000000..6eb9d8360c4a
--- /dev/null
+++ b/pkgs/applications/editors/neovim/neovide/bin.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, undmg
+, unzip
+, makeWrapper
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "neovide-bin";
+  version = "0.10.3";
+
+  src = fetchurl {
+    url = "https://github.com/neovide/neovide/releases/download/${version}/Neovide.dmg.zip";
+    sha256 = "sha256-+oupgom7NpUb1q4Uok7EE3zs7Ji8sWtXdvWCCtfIVFk=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ makeWrapper unzip undmg ];
+
+  sourceRoot = "Neovide.app";
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    ${unzip}/bin/unzip $src -d $TMPDIR
+    /usr/bin/hdiutil mount $TMPDIR/Neovide.dmg
+    cp -R /Volumes/Neovide/Neovide.app .
+    /usr/bin/hdiutil unmount /Volumes/Neovide
+    rm -r $TMPDIR/Neovide.dmg
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{Applications/Neovide.app,bin}
+    cp -R . $out/Applications/Neovide.app
+    makeWrapper $out/Applications/Neovide.app/Contents/MacOS/neovide $out/bin/neovide
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "No Nonsense Neovim Client in Rust";
+    homepage = "https://neovide.dev";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ stepbrobd ];
+    mainProgram = "neovide";
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b98217a2e6c3..a167c86c1e14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34132,6 +34132,7 @@ with pkgs;
   gnvim = callPackage ../applications/editors/neovim/gnvim/wrapper.nix { };
 
   neovide = callPackage ../applications/editors/neovim/neovide { };
+  neovide-bin = callPackage ../applications/editors/neovim/neovide/bin.nix { };
 
   neovim-remote = callPackage ../applications/editors/neovim/neovim-remote.nix { };
 
