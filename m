From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeself: add which to nativeBuildInputs
Date: Tue, 02 Jun 2020 05:36:24 +0000
Message-ID: <89343.patch.405b300b1c52@nixpkgs.nixlore.dev>
In-Reply-To: <89343@nixpkgs.nixlore.dev>
References: <89343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89343/commits/405b300b1c52b981b3826745d9f90942a7b56b6b
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release requires which for the test runs, add it to
nativeBuildInputs to let the tests succeed.
---
 pkgs/applications/misc/makeself/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/makeself/default.nix b/pkgs/applications/misc/makeself/default.nix
index 6fcd86596fb3..b66214e87a97 100644
--- a/pkgs/applications/misc/makeself/default.nix
+++ b/pkgs/applications/misc/makeself/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, which }:
 
 stdenv.mkDerivation rec {
   version = "2.4.2";
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "07cq7q71bv3fwddkp2863ylry2ivds00f8sjy8npjpdbkailxm21";
   };
 
+  nativeBuildInputs = [ which ];
+
   patchPhase = "patchShebangs test";
 
   doCheck = true;
