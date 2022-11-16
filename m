From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] audiobookshelf: init at 2.2.11
Date: Wed, 16 Nov 2022 21:08:00 +0000
Message-ID: <201552.patch.27cd21c1b4e2@nixpkgs.nixlore.dev>
In-Reply-To: <201552@nixpkgs.nixlore.dev>
References: <201552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201552/commits/27cd21c1b4e23a7978369d5b6b87e149525de00a
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/audiobookshelf/default.nix       | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/servers/web-apps/audiobookshelf/default.nix

diff --git a/pkgs/servers/web-apps/audiobookshelf/default.nix b/pkgs/servers/web-apps/audiobookshelf/default.nix
new file mode 100644
index 000000000000..966e07fc5c21
--- /dev/null
+++ b/pkgs/servers/web-apps/audiobookshelf/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, fetchFromGitHub
+, buildNpmPackage
+, stdenv
+, nodejs
+, ffmpeg
+}:
+
+let
+
+  pname = "audiobookshelf";
+  version = "2.2.11";
+
+  src = fetchFromGitHub {
+    owner = "advplyr";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-ZDFOrDyzkGLDODfQJWO7nljrMFbq2pyDkCEN443A8m0=";
+  };
+
+  client = buildNpmPackage rec {
+    inherit src version;
+    pname = "audiobookshelf-client";
+
+    sourceRoot = "source/client";
+
+    NODE_OPTIONS = "--openssl-legacy-provider";
+    npmDepsHash = "sha256-IUTV0sWyMscN4CqaEprAARI/R1eYyQ0G6BrzNuzGojw=";
+
+    npmBuildScript = "generate";
+    installPhase = ''
+      mkdir -p $out/share
+      mv dist $out/share/audiobookshelf-client
+    '';
+  };
+in
+buildNpmPackage {
+  inherit src version pname;
+
+  npmDepsHash = "sha256-42qG/OLoPmKrRL44POoLtk5kzVQX2ZXmEfSOaUHL4lw=";
+
+  npmInstallFlags = "--only-production";
+
+  buildPhase = ''
+    mkdir -p "$out/bin" "$out/lib/audiobookshelf/client/dist"
+    cp prod.js "$out/lib/audiobookshelf"
+    cp package* "$out/lib/audiobookshelf"
+    cp -r server "$out/lib/audiobookshelf"
+    cp -r node_modules "$out/lib/audiobookshelf"
+    cp -r ${client}/share/audiobookshelf-client/*  "$out/lib/audiobookshelf/client/dist"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper ${nodejs}/bin/node "$out/bin/audiobookshelf" --add-flags "$out/lib/audiobookshelf/prod.js" \
+      --prefix PATH : ${ lib.makeBinPath [ffmpeg]} \
+      --prefix SOURCE : "nixos"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Self-hosted audiobook and podcast server";
+    homepage = "https://github.com/advplyr/audiobookshelf";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b15a51fbcb9a..d1d746b8f253 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3433,6 +3433,8 @@ with pkgs;
 
   atftp = callPackage ../tools/networking/atftp { };
 
+  audiobookshelf = callPackage ../servers/web-apps/audiobookshelf { };
+
   authoscope = callPackage ../tools/security/authoscope {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
