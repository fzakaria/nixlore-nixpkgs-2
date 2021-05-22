From: "NomisIV" <simon@nomisiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdfonts-patcher: init at v2.1.0
Date: Sat, 22 May 2021 16:19:50 +0000
Message-ID: <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
In-Reply-To: <124042@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042/commits/62c44350f3ce067fd852e847aa1cce5e6b388d84
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts-patcher/default.nix | 42 ++++++++++++++++
 pkgs/data/fonts/nerdfonts-patcher/wrapper.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 94 insertions(+)
 create mode 100644 pkgs/data/fonts/nerdfonts-patcher/default.nix
 create mode 100644 pkgs/data/fonts/nerdfonts-patcher/wrapper.nix

diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
new file mode 100644
index 000000000000..adff8fd7e4c3
--- /dev/null
+++ b/pkgs/data/fonts/nerdfonts-patcher/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nerdfonts-patcher-unwrapped";
+  version = "v2.1.0";
+
+  # This repo is approximately 2.2GB in size, and the font patcher isn't available separately
+  # see this issue: https://github.com/ryanoasis/nerd-fonts/issues/484
+  # The fork mentioned in the issue could be used, but I don't know how updated it is and will be.
+  src = fetchFromGitHub {
+    owner = "ryanoasis";
+    repo = "nerd-fonts";
+    rev = version;
+    sha256 = "sha256-j0cLZHOLyoItdvLOQVQVurY3ARtndv0FZTynaYJPR9E=";
+  };
+
+  # Only install what we actually need (font-patcher and src/glyphs/*)
+  installPhase = ''
+    mkdir -p $out
+    cp font-patcher $out
+    mkdir -p $out/src/glyphs
+    cp src/glyphs/* $out/src/glyphs/
+  '';
+
+  meta = with lib; {
+    description = "Iconic font aggregator, collection, & patcher. 3,600+ icons, 50+ patched fonts";
+    longDescription = ''
+      Nerd Fonts is a project that attempts to patch as many developer targeted
+      and/or used fonts as possible. The patch is to specifically add a high
+      number of additional glyphs from popular 'iconic fonts' such as Font
+      Awesome, Devicons, Octicons, and others.
+    '';
+    homepage = "https://nerdfonts.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      nomisiv
+    ];
+  };
+}
diff --git a/pkgs/data/fonts/nerdfonts-patcher/wrapper.nix b/pkgs/data/fonts/nerdfonts-patcher/wrapper.nix
new file mode 100644
index 000000000000..d8e9e004d4db
--- /dev/null
+++ b/pkgs/data/fonts/nerdfonts-patcher/wrapper.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, lib
+, nerdfonts-patcher-unwrapped
+, python3
+, fontforge
+
+, fontPackage ? null
+, fontName ? null
+, glyphFlags ? "-c"
+}:
+
+# assert fontPackage != null;
+# assert fontName != null;
+
+stdenv.mkDerivation rec {
+  pname = toString fontName + "-nerd-font";
+  version = "v2.1.0";
+
+  nativeBuildInputs = [
+    nerdfonts-patcher-unwrapped
+    python3
+    fontforge
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p $out/share/fonts
+    find ${toString fontPackage}/share/fonts/**/*.{ttf,otf} \
+      -exec python ${nerdfonts-patcher-unwrapped}/font-patcher \
+      ${glyphFlags} -o $out/share/fonts/ {} \;
+    runHook postBuild
+  '';
+
+  meta = with lib; {
+    description = "Iconic font aggregator, collection, & patcher. 3,600+ icons, 50+ patched fonts";
+    longDescription = ''
+      Nerd Fonts is a project that attempts to patch as many developer targeted
+      and/or used fonts as possible. The patch is to specifically add a high
+      number of additional glyphs from popular 'iconic fonts' such as Font
+      Awesome, Devicons, Octicons, and others.
+    '';
+    homepage = "https://nerdfonts.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      nomisiv
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3ef9e0df2a6..44ec0c359a43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6939,6 +6939,10 @@ in
 
   nerdfonts = callPackage ../data/fonts/nerdfonts { };
 
+  nerdfonts-patcher-unwrapped = callPackage ../data/fonts/nerdfonts-patcher { };
+
+  nerdfonts-patcher = callPackage ../data/fonts/nerdfonts-patcher/wrapper.nix { };
+
   nestopia = callPackage ../misc/emulators/nestopia { };
 
   netatalk = callPackage ../tools/filesystems/netatalk { };
