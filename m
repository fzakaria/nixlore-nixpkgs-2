From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rnp: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 22:00:54 +0000
Message-ID: <602069.patch.399486d8af29@nixpkgs.nixlore.dev>
In-Reply-To: <602069@nixpkgs.nixlore.dev>
References: <602069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602069/commits/399486d8af29e29e9fc9d6d11ddfe77faca97772
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rn/rnp/package.nix b/pkgs/by-name/rn/rnp/package.nix
index c3eff4c93851..69d0ff9a0621 100644
--- a/pkgs/by-name/rn/rnp/package.nix
+++ b/pkgs/by-name/rn/rnp/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     json_c
     botan3
     sexpp
+    gtest # Tests are always built
   ];
 
   patches = [
@@ -48,11 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSYSTEM_LIBSEXPP=on"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     asciidoctor
     cmake
     gnupg
-    gtest
     pkg-config
     python3
   ];
