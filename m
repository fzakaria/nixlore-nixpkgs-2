From: "Skyler Grey" <skyler3665@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: Passthru version when wrapping compilers
Date: Sun, 09 Apr 2023 15:51:30 +0000
Message-ID: <225449.patch.046152d7b7b8@nixpkgs.nixlore.dev>
In-Reply-To: <225449@nixpkgs.nixlore.dev>
References: <225449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225449/commits/046152d7b7b81f6816109742fa06c5b17104dee3
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting `nixpkgs.config.replaceStdenv = {pkgs}: pkgs.ccacheStdenv`
there would sometimes be an error "attribute 'version' missing" on
gccForLibs, suggesting we internally expect this to always have a
version attribute.

This commit passes through the compiler version with ccache so that we
can still read it in parts of nixpkgs where it's needed

Signed-off-by: Skyler Grey <skyler3665@gmail.com>
---
 pkgs/development/tools/misc/ccache/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index df12d6c2c72c..57bbe66dc2c0 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       passthru = {
         isClang = unwrappedCC.isClang or false;
         isGNU = unwrappedCC.isGNU or false;
+        version = unwrappedCC.version;
       };
       inherit (unwrappedCC) lib;
       nativeBuildInputs = [ makeWrapper ];
