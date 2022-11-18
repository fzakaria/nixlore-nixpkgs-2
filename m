From: "Pierce Bartine" <piercebartine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sapling: init at 20221116-203146-2c1a971a
Date: Fri, 18 Nov 2022 19:34:04 +0000
Message-ID: <201798.patch.551bec5ed347@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798/commits/551bec5ed34726065d447fd386ba7007f3f4842f
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../version-management/sapling/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/version-management/sapling/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ee4cc8dffbc4..c91976a4be80 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10636,6 +10636,12 @@
     githubId = 84886;
     name = "Paul Baecher";
   };
+  pbar = {
+    email = "pbar1@users.noreply.github.com";
+    github = "pbar1";
+    githubId = 26949935;
+    name = "Pierce Bartine";
+  };
   pbogdan = {
     email = "ppbogdan@gmail.com";
     github = "pbogdan";
diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
new file mode 100644
index 000000000000..a1426731189e
--- /dev/null
+++ b/pkgs/applications/version-management/sapling/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, fetchurl, autoPatchelfHook, dpkg, gcc-unwrapped, zlib, pkg-config, openssl, python310 }:
+
+# TODO: Build Sapling from source
+# This is currently hard. The canonical way to build, `make install-oss`, pulls
+# dependencies from the network which isn't hermetic. It also copies a bunch of
+# artifacts (conch_paser.so, edenscm-isl, ghstack, and a few others) into the
+# target, which would need to be replicated.
+let
+  version = "20221116-203146-2c1a971a";
+  binaryVersion = "0.0-${builtins.replaceStrings ["-"] ["."] version}";
+in
+stdenv.mkDerivation rec {
+  name = "sapling";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/facebook/sapling/releases/download/${version}/sapling_${binaryVersion}_amd64.Ubuntu22.04.deb";
+    sha256 = "sha256-Lj8psxadt3AKF+0bjysxp0wLWbpeMoTXjAe9VB8rI28=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    gcc-unwrapped
+    zlib
+    openssl
+    python310
+  ];
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    mkdir -p $out
+    dpkg -x $src $out
+    mv $out/usr/* $out
+    rm -rf $out/usr
+  '';
+
+  meta = {
+    description = "A scalable, user-friendly source control system";
+    homepage = "https://sapling-scm.com/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ pbar ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ab3efcda739..ca935da55f30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30326,6 +30326,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
+  sapling = callPackage ../applications/version-management/sapling { };
+
   mercurialFull = mercurial.override { fullBuild = true; };
 
   merkaartor = libsForQt5.callPackage ../applications/misc/merkaartor { };
