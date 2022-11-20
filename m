From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fix cross compilation / build without docs
Date: Sun, 20 Nov 2022 13:01:50 +0000
Message-ID: <202043.patch.557c941001c1@nixpkgs.nixlore.dev>
In-Reply-To: <202043@nixpkgs.nixlore.dev>
References: <202043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202043/commits/557c941001c15d69ab138777779b38ca3a69ad12
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index b38ba682a76b..50050bc7f953 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dgtk_doc=${lib.boolToString buildDocs}"
     "-Dnls=enabled"
     "-Ddevbindir=${placeholder "dev"}/bin"
-  ] ++ lib.optionals (!stdenv.isDarwin) [
+  ] ++ lib.optionals (buildDocs && !stdenv.isDarwin) [
     "-Dman=true"                # broken on Darwin
   ];
 
