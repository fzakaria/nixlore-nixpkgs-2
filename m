From: "followin" <dlike.version10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] jetbrains-rust-rover: fix plugin tests, remove autopatching of plugins shipped with ide
Date: Fri, 15 Sep 2023 12:10:33 +0000
Message-ID: <255283.patch.b9eceb590ff6@nixpkgs.nixlore.dev>
In-Reply-To: <255283@nixpkgs.nixlore.dev>
References: <255283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255283/commits/b9eceb590ff6be653b8d34f642f1b13be89b4ea0
X-GitHub-Login: Followin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 86b182ecf308..1467f960f7ef 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -17,8 +17,6 @@
 , openssl
 , expat
 , libxcrypt-legacy
-, audit
-, linux-pam
 , vmopts ? null
 }:
 
@@ -312,8 +310,6 @@ let
         libdbusmenu
         openssl.out
         libxcrypt-legacy
-        audit
-        linux-pam
       ];
       dontAutoPatchelf = true;
       postFixup = (attrs.postFixup or "") + lib.optionalString (stdenv.isLinux) ''
@@ -332,7 +328,6 @@ let
             --replace-needed libcrypto.so.10 libcrypto.so
 
           autoPatchelf $PWD/bin
-          autoPatchelf $PWD/plugins
         )
       '';
     });
