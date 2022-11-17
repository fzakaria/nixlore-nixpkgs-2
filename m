From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nodePackages.readability-cli: use srcOnly (thanks to @marsam)
Date: Thu, 17 Nov 2022 22:13:50 +0000
Message-ID: <201686.patch.ccedab42b564@nixpkgs.nixlore.dev>
In-Reply-To: <201686@nixpkgs.nixlore.dev>
References: <201686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201686/commits/ccedab42b5646b680bfc3e21baf7e87edb326223
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfac3e29cb489552a308dd422a84f65419d61736)
---
 pkgs/development/node-packages/overrides.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 5f4c6add2cda..5425aeab8790 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -458,11 +458,10 @@ final: prev: {
     #
     # Need to wrap the source, instead of patching in patchPhase, because
     # buildNodePackage only unpacks sources in the installPhase.
-    src = stdenv.mkDerivation {
+    src = pkgs.srcOnly {
       src = oldAttrs.src;
-      name = oldAttrs.name + "-src";
+      name = oldAttrs.name;
       patchPhase = "chmod a-x readable.ts";
-      installPhase = ''cp -r . "$out"'';
     };
 
     nativeBuildInputs = [ pkgs.pkg-config ];
