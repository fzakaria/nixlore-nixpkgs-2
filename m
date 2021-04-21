From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meme: rename to meme-image-generator
Date: Wed, 21 Apr 2021 15:55:50 +0000
Message-ID: <120079.patch.6942d609feaf@nixpkgs.nixlore.dev>
In-Reply-To: <120079@nixpkgs.nixlore.dev>
References: <120079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120079/commits/6942d609feaf452592dcdfc270c80e15c5fadc68
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are established projects (not currently in nixpkgs) called
"meme" https://repology.org/projects/?search=meme
so I feel like it's better to free up the namespace.
I adopted the name used by repology.
---
 .../graphics/meme-image-generator/default.nix | 29 +++++++++++++++++++
 pkgs/applications/graphics/meme/default.nix   | 29 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/graphics/meme-image-generator/default.nix
 delete mode 100644 pkgs/applications/graphics/meme/default.nix

diff --git a/pkgs/applications/graphics/meme-image-generator/default.nix b/pkgs/applications/graphics/meme-image-generator/default.nix
new file mode 100644
index 000000000000..1bdc7a9ca308
--- /dev/null
+++ b/pkgs/applications/graphics/meme-image-generator/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, unstableGitUpdater
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule {
+  pname = "meme-image-generator";
+  version = "unstable-2020-05-28";
+
+  src = fetchFromGitHub {
+    owner = "nomad-software";
+    repo = "meme";
+    rev = "33a8b7d0de6996294a0464a605dacc17b26a6b02";
+    sha256 = "05h8d6pjszhr49xqg02nw94hm95kb7w1i7nw8jxi582fxxm2qbnm";
+  };
+
+  vendorSha256 = null;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "A command line utility for creating image macro style memes";
+    homepage = "https://github.com/nomad-software/meme";
+    license = licenses.mit;
+    maintainers = [ maintainers.fgaz ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/applications/graphics/meme/default.nix b/pkgs/applications/graphics/meme/default.nix
deleted file mode 100644
index d06ff027c5bb..000000000000
--- a/pkgs/applications/graphics/meme/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, unstableGitUpdater
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule {
-  pname = "meme";
-  version = "unstable-2020-05-28";
-
-  src = fetchFromGitHub {
-    owner = "nomad-software";
-    repo = "meme";
-    rev = "33a8b7d0de6996294a0464a605dacc17b26a6b02";
-    sha256 = "05h8d6pjszhr49xqg02nw94hm95kb7w1i7nw8jxi582fxxm2qbnm";
-  };
-
-  vendorSha256 = null;
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = with lib; {
-    description = "A command line utility for creating image macro style memes";
-    homepage = "https://github.com/nomad-software/meme";
-    license = licenses.mit;
-    maintainers = [ maintainers.fgaz ];
-    platforms = with platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a251f76fecd0..5c23b2e20e35 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -421,6 +421,7 @@ mapAliases ({
   mathics = throw "mathics has been removed from nixpkgs, as it's unmaintained"; # added 2020-08-15
   matrique = spectral; # added 2020-01-27
   mbedtls_1_3 = throw "mbedtls_1_3 is end of life, see https://tls.mbed.org/kb/how-to/upgrade-2.0"; # added 2019-12-08
+  meme = meme-image-generator; # added 2021-04-21
   mess = mame; # added 2019-10-30
   mcgrid = throw "mcgrid has been removed from nixpkgs, as it's not compatible with rivet 3"; # added 2020-05-23
   mcomix = throw "mcomix has been removed from nixpkgs, as it's unmaintained; try mcomix3 a Python 3 fork"; # added 2019-12-10, modified 2020-11-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d62d047c91d0..869642570cd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24387,7 +24387,7 @@ in
 
   melonDS = libsForQt5.callPackage ../misc/emulators/melonDS { };
 
-  meme = callPackage ../applications/graphics/meme { };
+  meme-image-generator = callPackage ../applications/graphics/meme-image-generator { };
 
   meme-suite = callPackage ../applications/science/biology/meme-suite { };
 
