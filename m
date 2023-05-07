From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kcgi: 0.10.8 -> 0.13.0
Date: Sun, 07 May 2023 21:09:46 +0000
Message-ID: <230577.patch.ca00d5befc9d@nixpkgs.nixlore.dev>
In-Reply-To: <230577@nixpkgs.nixlore.dev>
References: <230577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230577/commits/ca00d5befc9d7b83f973dc4a6da24b23258cd56a
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/kcgi/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/kcgi/default.nix b/pkgs/development/web/kcgi/default.nix
index 84bfc654c773..7e6b6453e970 100644
--- a/pkgs/development/web/kcgi/default.nix
+++ b/pkgs/development/web/kcgi/default.nix
@@ -1,22 +1,22 @@
-{ lib, stdenv, pkg-config, fetchFromGitHub, libbsd }:
+{ lib, stdenv, pkg-config, fetchFromGitHub, libbsd, bmake, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "kcgi";
-  version = "0.10.8";
+  version = "0.13.0";
   underscoreVersion = lib.replaceStrings ["."] ["_"] version;
 
   src = fetchFromGitHub {
     owner = "kristapsdz";
     repo = pname;
     rev = "VERSION_${underscoreVersion}";
-    sha256 = "0ha6r7bcgf6pcn5gbd2sl7835givhda1jql49c232f1iair1yqyp";
+    sha256 = "sha256-3/2oL5n4j/4Iwxam6SaPmThSoIY7c2l3EnYlnwjNifk=";
   };
   patchPhase = ''substituteInPlace configure \
     --replace /usr/local /
   '';
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ] ++ lib.optionals stdenv.isLinux [ libbsd ] ;
+  nativeBuildInputs = [ pkg-config bmake ];
+  buildInputs = [ zlib ] ++ lib.optionals stdenv.isLinux [ libbsd ] ;
 
   dontAddPrefix = true;
 
