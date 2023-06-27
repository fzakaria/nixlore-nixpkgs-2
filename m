From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoview: init at 2.3.13
Date: Tue, 27 Jun 2023 21:56:09 +0000
Message-ID: <240207.patch.d7d4f598de9d@nixpkgs.nixlore.dev>
In-Reply-To: <240207@nixpkgs.nixlore.dev>
References: <240207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240207/commits/d7d4f598de9d8ffd4f6bf3e6ae3818e3c05f522e
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoview/backend.nix  | 45 +++++++++++++++++++++++++
 pkgs/by-name/ph/photoview/frontend.nix | 24 ++++++++++++++
 pkgs/by-name/ph/photoview/package.nix  | 46 ++++++++++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/ph/photoview/backend.nix
 create mode 100644 pkgs/by-name/ph/photoview/frontend.nix
 create mode 100644 pkgs/by-name/ph/photoview/package.nix

diff --git a/pkgs/by-name/ph/photoview/backend.nix b/pkgs/by-name/ph/photoview/backend.nix
new file mode 100644
index 000000000000..4c27dc95ce56
--- /dev/null
+++ b/pkgs/by-name/ph/photoview/backend.nix
@@ -0,0 +1,45 @@
+{
+  src,
+  version,
+  lib,
+  buildGoModule,
+  makeWrapper,
+  dlib,
+  libjpeg,
+  libheif,
+  blas,
+  lapack,
+  exiftool,
+  pkg-config,
+}:
+buildGoModule {
+  pname = "photoview-backend";
+  inherit version;
+
+  src = src + "/api/";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [
+    dlib
+    libjpeg
+    libheif
+    blas
+    lapack
+  ];
+
+  vendorHash = "sha256-0SWywy9YdPtgvxRhwKhKvspPmhbnibSuhvzhsjIQvZk=";
+
+  postInstall = ''
+    mkdir -p $out/share/photoview
+    cp -R data $out/share/photoview/
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/api \
+      --set PHOTOVIEW_FACE_RECOGNITION_MODELS_PATH $out/share/photoview/data/models \
+      --set PATH ${lib.makeBinPath [ exiftool ]}
+  '';
+}
diff --git a/pkgs/by-name/ph/photoview/frontend.nix b/pkgs/by-name/ph/photoview/frontend.nix
new file mode 100644
index 000000000000..6264b1ab8dab
--- /dev/null
+++ b/pkgs/by-name/ph/photoview/frontend.nix
@@ -0,0 +1,24 @@
+{
+  src,
+  version,
+  lib,
+  buildNpmPackage,
+  nodejs_20,
+}:
+buildNpmPackage {
+  pname = "photoview-frontend";
+  inherit version;
+  nodejs = nodejs_20;
+
+  src = src + "/ui/";
+
+  npmDepsHash = "sha256-31CyjyNd85hNg4MXIWctoQ3YgorGqCMz+wDAu/K1lWo=";
+  makeCacheWritable = true;
+  npmPackFlags = [
+    "--ignore-scripts"
+    "--cache"
+    "cache"
+  ];
+
+  NODE_ENV = "production npm prune";
+}
diff --git a/pkgs/by-name/ph/photoview/package.nix b/pkgs/by-name/ph/photoview/package.nix
new file mode 100644
index 000000000000..2e311ea7bf67
--- /dev/null
+++ b/pkgs/by-name/ph/photoview/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromGitHub,
+  callPackage,
+  stdenv,
+  makeWrapper,
+  lib,
+}:
+let
+  version = "2.3.13";
+  pname = "photoview";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v" + version;
+    hash = "sha256-O6k5nbiWTsuOi8YLX0rsZJ9dOIo5d6pdwjhFZrdwI0E=";
+  };
+  backend = callPackage ./backend.nix { inherit src version; };
+  frontend = callPackage ./frontend.nix { inherit src version; };
+in
+stdenv.mkDerivation {
+  inherit pname version;
+  dontUnpack = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    ln -s ${backend}/bin/api $out/bin/photoview-backend
+    wrapProgram $out/bin/photoview-backend \
+      --set PHOTOVIEW_UI_PATH $out/lib/node_modules/photoview-ui/dist \
+      --set PHOTOVIEW_SERVE_UI 1
+    ln -s ${frontend}/lib $out/lib
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://photoview.github.io/";
+    description = "Photo gallery for self-hosted personal servers";
+    platforms = platforms.unix;
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ samw ];
+    mainProgram = "photoview-backend";
+  };
+}
