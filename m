From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cue-music: init at 0.9.18
Date: Mon, 14 Aug 2023 11:04:31 +0000
Message-ID: <249095.patch.1e26c0451029@nixpkgs.nixlore.dev>
In-Reply-To: <249095@nixpkgs.nixlore.dev>
References: <249095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249095/commits/1e26c04510297a19ab95120bd315539249b9a80f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Listen to music in the terminal.
---
 pkgs/applications/audio/cue/default.nix | 57 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/audio/cue/default.nix

diff --git a/pkgs/applications/audio/cue/default.nix b/pkgs/applications/audio/cue/default.nix
new file mode 100644
index 000000000000..120e0863a7f5
--- /dev/null
+++ b/pkgs/applications/audio/cue/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, chafa
+, ffmpeg
+, fftwFloat
+, freeimage
+, glib
+, pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cue";
+  version = "0.9.18";
+
+  src = fetchFromGitHub {
+    owner = "ravachol";
+    repo = "cue";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-coW9tATbUX6Pi+fFFQ+7J0QuNyQo55ajSrGkKsqZGjg=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    chafa
+    ffmpeg
+    fftwFloat
+    freeimage
+    glib
+  ];
+
+  buildFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin cue
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A command-line music player";
+    homepage = "https://github.com/ravachol/cue";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "cue";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0065ed24cb76..31ef9531eed9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8083,6 +8083,8 @@ with pkgs;
 
   fdk-aac-encoder = callPackage ../applications/audio/fdkaac { };
 
+  cue-music = callPackage ../applications/audio/cue { };
+
   fead = callPackage ../applications/misc/fead { };
 
   feedgnuplot = callPackage ../tools/graphics/feedgnuplot { };
