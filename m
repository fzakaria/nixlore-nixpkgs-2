From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: add `libxcrypt` to `nativeBuildInputs`
Date: Thu, 27 Oct 2022 18:33:46 +0000
Message-ID: <198111.patch.33fdf9c7eebc@nixpkgs.nixlore.dev>
In-Reply-To: <198111@nixpkgs.nixlore.dev>
References: <198111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198111/commits/33fdf9c7eebcac563521ca947adccebb2a13f777
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index d1b7c6829557..401af0889ad9 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -27,6 +27,7 @@ let
     , system-sendmail
     , valgrind
     , xcbuild
+    , libxcrypt
 
     , version
     , hash
@@ -198,7 +199,7 @@ let
 
           enableParallelBuilding = true;
 
-          nativeBuildInputs = [ autoconf automake bison flex libtool pkg-config re2c ]
+          nativeBuildInputs = [ autoconf automake bison flex libtool pkg-config re2c libxcrypt ]
             ++ lib.optional stdenv.isDarwin xcbuild;
 
           buildInputs =
