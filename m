From: "janabhumi" <dmitriy@ideascup.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa: add gitSupport input parameter...
Date: Tue, 13 Sep 2022 21:11:04 +0000
Message-ID: <191115.patch.bdc6c12eb36a@nixpkgs.nixlore.dev>
In-Reply-To: <191115@nixpkgs.nixlore.dev>
References: <191115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191115/commits/bdc6c12eb36a20883f5e3776b011d160d8a3fe33
X-GitHub-Login: pleshevskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for a more convenient way to configure the package.
---
 pkgs/tools/misc/exa/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
index 40fcc8b01c21..108155b6ad6d 100644
--- a/pkgs/tools/misc/exa/default.nix
+++ b/pkgs/tools/misc/exa/default.nix
@@ -1,5 +1,15 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, cmake, pandoc, pkg-config, zlib
-, Security, libiconv, installShellFiles
+{ lib
+, gitSupport ? true
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, cmake
+, pandoc
+, pkg-config
+, zlib
+, Security
+, libiconv
+, installShellFiles
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,6 +36,9 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ zlib ]
     ++ lib.optionals stdenv.isDarwin [ libiconv Security ];
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optional gitSupport "git";
+
   outputs = [ "out" "man" ];
 
   postInstall = ''
