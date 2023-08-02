From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iris-cli: init at 0.1
Date: Wed, 02 Aug 2023 07:14:20 +0000
Message-ID: <246726.patch.a876d1b47340@nixpkgs.nixlore.dev>
In-Reply-To: <246726@nixpkgs.nixlore.dev>
References: <246726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246726/commits/a876d1b47340e68484ffebe2d2117e08a0ab36a6
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/development/libraries/lexbor/default.nix |  2 +-
 pkgs/tools/misc/iris-cli/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/iris-cli/default.nix

diff --git a/pkgs/development/libraries/lexbor/default.nix b/pkgs/development/libraries/lexbor/default.nix
index fcf70842eb24..7b9abd168c66 100644
--- a/pkgs/development/libraries/lexbor/default.nix
+++ b/pkgs/development/libraries/lexbor/default.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "liblexbor";
+  pname = "lexbor";
   version = "unstable-2021-12-20";
 
   src = fetchFromGitHub {
diff --git a/pkgs/tools/misc/iris-cli/default.nix b/pkgs/tools/misc/iris-cli/default.nix
new file mode 100644
index 000000000000..10f2abb8367b
--- /dev/null
+++ b/pkgs/tools/misc/iris-cli/default.nix
@@ -0,0 +1,44 @@
+{
+  lib
+, fetchFromGitHub
+, stdenv
+, lexbor
+, curl
+, pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "iris-cli";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "iris-cli";
+    repo = "iris";
+    rev = "v${version}";
+    hash = "sha256-GUFDWZrtauN1pEWmnDUnUPwEEw0Pp2qKFrsFX0Ou9/E=";
+  };
+
+  buildInputs = [ lexbor curl pkg-config ];
+
+  preBuild = ''
+    ls
+    mkdir bin
+  '';
+
+  buildPhase = ''
+    make modules
+    make build
+  '';
+
+  installPhase = ''
+    DESTDIR=$out make install
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/iris-cli/iris";
+    description = "An eater & feeder of information";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cafkafk ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04c7a2ad45cf..2c0be9b83f1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5656,6 +5656,8 @@ with pkgs;
 
   lepton-eda = callPackage ../applications/science/electronics/lepton-eda { };
 
+  lexbor = callPackage ../development/libraries/lexbor { };
+
   lexend = callPackage ../data/fonts/lexend { };
 
   lexicon = callPackage ../tools/admin/lexicon { };
