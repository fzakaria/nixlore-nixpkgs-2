From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nodePackages.readability-cli: use srcOnly (thanks to @marsam)
Date: Thu, 12 Jan 2023 12:30:27 +0000
Message-ID: <210346.patch.dfac3e29cb48@nixpkgs.nixlore.dev>
In-Reply-To: <210346@nixpkgs.nixlore.dev>
References: <210346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210346/commits/dfac3e29cb489552a308dd422a84f65419d61736
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 6b14a4612b1a..51648536ea58 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -450,11 +450,10 @@ final: prev: {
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
