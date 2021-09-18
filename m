From: "Michael Stone" <m@mstone.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sigtool: remove unnecessary dependencies
Date: Sat, 18 Sep 2021 18:38:33 +0000
Message-ID: <138453.patch.f3a51426345d@nixpkgs.nixlore.dev>
In-Reply-To: <138453@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453/commits/f3a51426345ddec18b8f2339249f83cedeef3e1d
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/sigtool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/sigtool/default.nix b/pkgs/os-specific/darwin/sigtool/default.nix
index e89fa4009258..2de7f800dd3c 100644
--- a/pkgs/os-specific/darwin/sigtool/default.nix
+++ b/pkgs/os-specific/darwin/sigtool/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, makeWrapper, openssl }:
+{ lib, stdenv, fetchFromGitHub, pkg-config, openssl }:
 
 stdenv.mkDerivation {
   name = "sigtool";
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
     sha256 = "sha256-iCsdklN3crFx6CKsMIUP/fA3twLh4ArQh7OsVug5UjE=";
   };
 
-  nativeBuildInputs = [ pkg-config makeWrapper ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
   installFlags = [ "PREFIX=$(out)" ];
