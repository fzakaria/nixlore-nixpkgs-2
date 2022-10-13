From: "Arul Agrawal" <me@arul.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/misc/renameutils/default.nix
Date: Thu, 13 Oct 2022 12:59:51 +0000
Message-ID: <195807.patch.0f5d55602d39@nixpkgs.nixlore.dev>
In-Reply-To: <195807@nixpkgs.nixlore.dev>
References: <195807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195807/commits/0f5d55602d39a4fef9dd1443d39b53119c3a2751
X-GitHub-Login: arulagrawal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unneeded coreutils buildinput

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/renameutils/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/renameutils/default.nix b/pkgs/tools/misc/renameutils/default.nix
index f59a79bf277c..077c8af3cbb4 100644
--- a/pkgs/tools/misc/renameutils/default.nix
+++ b/pkgs/tools/misc/renameutils/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ readline ];
-  buildInputs = lib.optionals stdenv.isDarwin [ coreutils ];
 
   postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace src/apply.c \
