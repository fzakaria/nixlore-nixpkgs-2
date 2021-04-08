From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] place-cursor-at: init at 1.0.1
Date: Thu, 08 Apr 2021 19:36:03 +0000
Message-ID: <118845.patch.fa68ac74f2a5@nixpkgs.nixlore.dev>
In-Reply-To: <118845@nixpkgs.nixlore.dev>
References: <118845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118845/commits/fa68ac74f2a57b0510c3f466693e91fb99312cbc
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it available in “release-20.09” as top-level package.
---
 .../misc/place-cursor-at/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/place-cursor-at/default.nix

diff --git a/pkgs/applications/misc/place-cursor-at/default.nix b/pkgs/applications/misc/place-cursor-at/default.nix
new file mode 100644
index 000000000000..6a11f1b1258d
--- /dev/null
+++ b/pkgs/applications/misc/place-cursor-at/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, fetchFromGitHub
+, haskellPackages
+, libXinerama
+}:
+let inherit (haskellPackages) base base-unicode-symbols X11; in
+haskellPackages.mkDerivation rec {
+  pname = "place-cursor-at";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "unclechu";
+    repo = "place-cursor-at";
+    rev = "v${version}";
+    sha256 = "1kryqcjnj33v6dva8nfb46qjw7ar9x7lhrns1ncns53xy2mdl9f0";
+  };
+
+  isExecutable = true;
+  isLibrary = false;
+  enableSharedExecutables = false;
+  enableLibraryProfiling = false;
+  doHaddock = false;
+  postFixup = "rm -rf $out/lib $out/nix-support $out/share/doc";
+
+  executableHaskellDepends = [ base base-unicode-symbols X11 ];
+  executableSystemDepends = [ libXinerama ];
+  homepage = "https://github.com/unclechu/place-cursor-at#readme";
+  description = "A utility for X11 that moves the mouse cursor using the keyboard";
+  license = stdenv.lib.licenses.gpl3;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c266569a70da..3b5e75300848 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25135,6 +25135,8 @@ in
 
   pioneers = callPackage ../games/pioneers { };
 
+  place-cursor-at = callPackage ../applications/misc/place-cursor-at {};
+
   planetary_annihilation = callPackage ../games/planetaryannihilation { };
 
   pong3d = callPackage ../games/pong3d { };
