From: "Guilherme" <guilhermehas@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] agdaPackages.cubical: 0.2 -> unstable
Date: Fri, 23 Jul 2021 22:06:26 +0000
Message-ID: <131280.patch.46174ff46bde@nixpkgs.nixlore.dev>
In-Reply-To: <131280@nixpkgs.nixlore.dev>
References: <131280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131280/commits/46174ff46bde01d09175509426627fe5dd52766a
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical/default.nix | 8 +++++---
 pkgs/top-level/all-packages.nix                     | 1 +
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 241caf16d679..250840ac3a85 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -4,17 +4,19 @@ mkDerivation rec {
 
   # Version 0.2 is meant to be used with the Agda 2.6.1 compiler.
   pname = "cubical";
-  version = "0.2";
+  version = "unstable";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "agda";
-    rev = "v${version}";
-    sha256 = "07qlp2f189jvzbn3aqvpqk2zxpkmkxhhkjsn62iq436kxqj3z6c2";
+    rev = "d5030a9c89070255fc575add4e9f37b97e6a0c0c";
+    sha256 = "8WIrgAyA0bwFgtEjmwlvKQ7rZB91/Ppi8zOSq/qCTKE=";
   };
 
   LC_ALL = "en_US.UTF-8";
 
+  preConfigure = ''export AGDA_EXEC=agda'';
+
   # The cubical library has several `Everything.agda` files, which are
   # compiled through the make file they provide.
   nativeBuildInputs = [ ghc glibcLocales ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed1329180b20..4b02ab0438ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19095,6 +19095,7 @@ in
     inherit (haskellPackages) Agda;
   };
   agda = agdaPackages.agda;
+  agda-all = agda.withPackages(p: with p; [ standard-library cubical ]);
 
   ### DEVELOPMENT / LIBRARIES / JAVA
 
