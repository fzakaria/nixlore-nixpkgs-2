From: "Boey Maun Suang" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpica-tools: Fix build on Darwin
Date: Sat, 18 Feb 2023 16:58:22 +0000
Message-ID: <216982.patch.23c58893126d@nixpkgs.nixlore.dev>
In-Reply-To: <216982@nixpkgs.nixlore.dev>
References: <216982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216982/commits/23c58893126dc088dc1b45c4e7c5eece82fc7436
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/acpica-tools/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
index 92f30e4ddbc9..71624486743f 100644
--- a/pkgs/tools/system/acpica-tools/default.nix
+++ b/pkgs/tools/system/acpica-tools/default.nix
@@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-O3"
-    # Needed with GCC 12
+  ] ++ lib.optionals stdenv.cc.isGNU [
+    # Needed with GCC 12, but causes errors with Clang
     "-Wno-dangling-pointer"
   ];
 
