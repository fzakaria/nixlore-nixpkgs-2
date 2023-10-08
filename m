From: "B Spektor" <20343235+BSpwr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpgfrontend: init at 2.1.1
Date: Sun, 08 Oct 2023 20:12:29 +0000
Message-ID: <259832.patch.b7e430c3ffc8@nixpkgs.nixlore.dev>
In-Reply-To: <259832@nixpkgs.nixlore.dev>
References: <259832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259832/commits/b7e430c3ffc83a518dc58dd45a884f905aa28f9a
X-GitHub-Login: whimbree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../applications/misc/gpgfrontend/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/applications/misc/gpgfrontend/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a7041571a97b..02fd3cc1680b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18656,6 +18656,12 @@
     githubId = 13031455;
     name = "Jakob Schmutz";
   };
+  whimbree = {
+    email = "whimbree@pm.me";
+    name = "Bree Spektor";
+    github = "whimbree";
+    githubId = 20343235;
+  };
   WhiteBlackGoose = {
     email = "wbg@angouri.org";
     github = "WhiteBlackGoose";
diff --git a/pkgs/applications/misc/gpgfrontend/default.nix b/pkgs/applications/misc/gpgfrontend/default.nix
new file mode 100644
index 000000000000..52110e481f59
--- /dev/null
+++ b/pkgs/applications/misc/gpgfrontend/default.nix
@@ -0,0 +1,59 @@
+{ lib, stdenv, fetchFromGitHub, coreutils, cmake, ninja, qt6, boost, openssl, gpgme, libconfig, libarchive }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpgfrontend";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "saturneric";
+    repo = "gpgfrontend";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9iqywMGXV6PDPdQsUnjkZ7kEYG/6SRw3pXdo+iOkZUo=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ninja qt6.wrapQtAppsHook coreutils ];
+  buildInputs =
+    [ boost openssl qt6.qtbase qt6.qt5compat gpgme libconfig libarchive ];
+
+  cmakeFlags = [
+    "--no-warn-unused-cli"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  postConfigure = ''
+    substituteInPlace ../src/CMakeLists.txt \
+      --replace "/bin/mkdir" "${coreutils}/bin/mkdir"
+    substituteInPlace ../src/CMakeLists.txt \
+      --replace "/bin/mv" "${coreutils}/bin/mv"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp src/ui/libgpgfrontend_ui.so $out/lib/
+    cp src/core/libgpgfrontend_core.so $out/lib/
+
+    cp -r release/gpgfrontend/var/empty/bin $out/
+    cp -r release/gpgfrontend/var/empty/share $out/
+    cp -r release/gpgfrontend/usr/share $out/
+  '';
+
+  meta = with lib; {
+    description = "GUI frontend for GnuPG";
+    longDescription = ''
+    GpgFrontend is a free, open-source, robust yet user-friendly, compact and cross-platform tool for OpenPGP encryption. It stands out as an exceptional GUI frontend for the modern GnuPG (gpg).
+
+    When using GpgFrontend, you can:
+
+    - Rapidly encrypt files or text.
+    - Digitally sign your files or text with ease.
+    - Conveniently manage all your GPG keys on your device.
+    - Transfer all your GPG keys between devices safely and effortlessly.
+    '';
+    homepage = "https://github.com/saturneric/GpgFrontend";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.whimbree ];
+    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c527c613c979..3ff17c7978de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31626,6 +31626,8 @@ with pkgs;
 
   gpg-mdp = callPackage ../applications/misc/gpg-mdp { };
 
+  gpgfrontend = callPackage ../applications/misc/gpgfrontend { };
+
   greenfoot = callPackage ../applications/editors/greenfoot {
     openjdk = openjdk17.override {
       enableJavaFX = true;
