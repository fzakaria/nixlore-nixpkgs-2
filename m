From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsboat: Avoid duplicate contrib files
Date: Fri, 04 Nov 2022 08:47:59 +0000
Message-ID: <199486.patch.fcb9211bf1ad@nixpkgs.nixlore.dev>
In-Reply-To: <199486@nixpkgs.nixlore.dev>
References: <199486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199486/commits/fcb9211bf1ad27dd1361e19073f50b44b7fd77e8
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

already available in ~/.nix-profile/share/doc/newsboat/contrib
---
 pkgs/applications/networking/feedreaders/newsboat/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
index 464883ef8fca..182e0cb6469c 100644
--- a/pkgs/applications/networking/feedreaders/newsboat/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsboat/default.nix
@@ -49,7 +49,6 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     make prefix="$out" install
-    cp -r contrib $out
   '' + lib.optionalString stdenv.isDarwin ''
     for prog in $out/bin/*; do
       wrapProgram "$prog" --prefix DYLD_LIBRARY_PATH : "${stfl}/lib"
