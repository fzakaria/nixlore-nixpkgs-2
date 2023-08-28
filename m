From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stag-audio-tagger: init at 1.0.0
Date: Mon, 28 Aug 2023 00:14:44 +0000
Message-ID: <251863.patch.9bbe79289da7@nixpkgs.nixlore.dev>
In-Reply-To: <251863@nixpkgs.nixlore.dev>
References: <251863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251863/commits/9bbe79289da787981456a5e5976cb2bd25a72264
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sophie Tauchert <github@999eagle.moe>
---
 pkgs/applications/audio/stag/default.nix | 39 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/audio/stag/default.nix

diff --git a/pkgs/applications/audio/stag/default.nix b/pkgs/applications/audio/stag/default.nix
new file mode 100644
index 0000000000000..d97f3878d184b
--- /dev/null
+++ b/pkgs/applications/audio/stag/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, ncurses
+, taglib
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stag";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "smabie";
+    repo = "stag";
+    rev = "v${version}";
+    hash = "sha256-IWb6ZbPlFfEvZogPh8nMqXatrg206BTV2DYg7BMm7R4=";
+  };
+
+  buildInputs = [
+    ncurses
+    taglib
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv stag $out/bin/stag
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Public domain utf8 curses based audio file tagger";
+    homepage = "https://github.com/smabie/stag";
+    license = with licenses; [ publicDomain ];
+    maintainers = with maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cb9c464e1ebd..8730578589775 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6305,6 +6305,8 @@ with pkgs;
 
   stacs = callPackage ../tools/security/stacs { };
 
+  stag-audio-tagger = callPackage ../applications/audio/stag { };
+
   stagit = callPackage ../development/tools/stagit { };
 
   starboard = callPackage ../applications/networking/cluster/starboard { };
