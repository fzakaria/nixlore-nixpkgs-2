From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vrrtest: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:45:44 +0000
Message-ID: <602060.patch.fe4759abba0a@nixpkgs.nixlore.dev>
In-Reply-To: <602060@nixpkgs.nixlore.dev>
References: <602060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602060/commits/fe4759abba0a8a15d6473915ac4ac5d55c76aa3f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrrtest/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrrtest/package.nix b/pkgs/by-name/vr/vrrtest/package.nix
index e08a2fcdff80..037515476872 100644
--- a/pkgs/by-name/vr/vrrtest/package.nix
+++ b/pkgs/by-name/vr/vrrtest/package.nix
@@ -18,9 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xosnYd55fUas3p90oWUCT5p5Y37iX2nTxkcgejYWmLE=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  buildInputs = [ zip ];
+  nativeBuildInputs = [
+    makeWrapper
+    zip
+  ];
 
   buildPhase = ''
     runHook preBuild
