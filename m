From: "Corban Raun" <corban@raunco.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] universal-ctags: Fix for Darwin
Date: Wed, 09 Nov 2022 16:15:23 +0000
Message-ID: <200401.patch.f1221e56308a@nixpkgs.nixlore.dev>
In-Reply-To: <200401@nixpkgs.nixlore.dev>
References: <200401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200401/commits/f1221e56308a4ae1a2de327105524e4dcded2d98
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/universal-ctags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
index 362c1cbcb9d0..02d5a4e549da 100644
--- a/pkgs/development/tools/misc/universal-ctags/default.nix
+++ b/pkgs/development/tools/misc/universal-ctags/default.nix
@@ -38,13 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libseccomp
     libyaml
     pcre2
     libxml2
     jansson
   ]
-  ++ lib.optional stdenv.isDarwin libiconv;
+  ++ lib.optional stdenv.isDarwin libiconv
+  ++ lib.optional stdenv.isLinux libseccomp;
 
   configureFlags = [ "--enable-tmpdir=/tmp" ];
 
