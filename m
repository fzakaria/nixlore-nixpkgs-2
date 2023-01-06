From: "Chris Warburton" <chris@zipabout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.classInt: add libiconv dependency to fix build on darwin
Date: Fri, 06 Jan 2023 12:07:23 +0000
Message-ID: <209297.patch.802527baa201@nixpkgs.nixlore.dev>
In-Reply-To: <209297@nixpkgs.nixlore.dev>
References: <209297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209297/commits/802527baa201bf4699cda3826138d490c75e976f
X-GitHub-Login: chriswarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids 'ld: library not found for -liconv' on x86_64-darwin
---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 229410315150..a01c053f2ee6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -325,6 +325,7 @@ let
     Cardinal = [ pkgs.which ];
     chebpol = [ pkgs.fftw.dev ];
     ChemmineOB = with pkgs; [ openbabel pkg-config ];
+    classInt = lib.optional stdenv.isDarwin [ pkgs.libiconv ];
     curl = [ pkgs.curl.dev ];
     data_table = [ pkgs.zlib.dev ] ++ lib.optional stdenv.isDarwin pkgs.llvmPackages.openmp;
     devEMF = with pkgs; [ xorg.libXft.dev ];
