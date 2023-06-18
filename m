From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nodejs: remove no-op postPatch phase
Date: Sun, 18 Jun 2023 07:59:35 +0000
Message-ID: <238377.patch.c66389c6e1d8@nixpkgs.nixlore.dev>
In-Reply-To: <238377@nixpkgs.nixlore.dev>
References: <238377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238377/commits/c66389c6e1d8b1f08c9c8fbda0fdcf9436088b87
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tr1/type_traits replacement is only relevent for Node.js v6 that’s
reached EOL in 2019.
---
 pkgs/development/web/nodejs/nodejs.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 009e967c4dc9..7af19b39db05 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -116,14 +116,6 @@ let
 
     inherit patches;
 
-    # NB: be careful when running patchShebangs at patch phase. Some files are
-    # copied verbatim to the output with shabangs patched to store paths and
-    # subsequent patchShebangs at install phase would not update them.
-    postPatch = lib.optionalString stdenv.isDarwin ''
-      sed -i -e "s|tr1/type_traits|type_traits|g" \
-             -e "s|std::tr1|std|" src/util.h
-    '';
-
     doCheck = lib.versionAtLeast version "16"; # some tests fail on v14
 
     # Some dependencies required for tools/doc/node_modules (and therefore
