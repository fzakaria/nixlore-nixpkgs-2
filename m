From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scdoc: fix build with clang 16
Date: Thu, 05 Oct 2023 23:48:51 +0000
Message-ID: <259276.patch.69ab141db480@nixpkgs.nixlore.dev>
In-Reply-To: <259276@nixpkgs.nixlore.dev>
References: <259276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259276/commits/69ab141db48061a61412c39f4b609164bc6a3e63
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/scdoc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/typesetting/scdoc/default.nix b/pkgs/tools/typesetting/scdoc/default.nix
index 7ab2a82ed320..607d5a5e2da6 100644
--- a/pkgs/tools/typesetting/scdoc/default.nix
+++ b/pkgs/tools/typesetting/scdoc/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace Makefile \
       --replace "-static" ""
+    substituteInPlace include/str.h \
+      --replace "struct str *str_create();" "struct str *str_create(void);"
+    substituteInPlace src/string.c \
+      --replace "struct str *str_create() {" "struct str *str_create(void) {"
   '';
 
   makeFlags = [
