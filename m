From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzip: Fix static build
Date: Thu, 23 Jun 2022 17:07:20 +0000
Message-ID: <178765.patch.0d9095e4c792@nixpkgs.nixlore.dev>
In-Reply-To: <178765@nixpkgs.nixlore.dev>
References: <178765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178765/commits/0d9095e4c7921468255e9c26fc893884f67f056c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't build the regression tests because they don't build with
pkgsStatic and are not executed anyway.

(cherry picked from commit b97f46c807a4fafab450be0384a866ccf243fe35)
---
 pkgs/development/libraries/libzip/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
index 3620943d6c53..f794868baf0d 100644
--- a/pkgs/development/libraries/libzip/default.nix
+++ b/pkgs/development/libraries/libzip/default.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withOpenssl [ openssl ]
     ++ lib.optionals withZstd [ zstd ];
 
+  # Don't build the regression tests because they don't build with
+  # pkgsStatic and are not executed anyway.
+  cmakeFlags = [ "-DBUILD_REGRESS=0" ];
+
   preCheck = ''
     # regress/runtest is a generated file
     patchShebangs regress
