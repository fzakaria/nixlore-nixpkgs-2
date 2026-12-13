From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cling: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 22:03:56 +0000
Message-ID: <602071.patch.9e1dc74f8f37@nixpkgs.nixlore.dev>
In-Reply-To: <602071@nixpkgs.nixlore.dev>
References: <602071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602071/commits/9e1dc74f8f37a2ca8534256fce935ce5059cfd43
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cling/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
index f6a0f6626e34..27b91fcd8ea0 100644
--- a/pkgs/by-name/cl/cling/package.nix
+++ b/pkgs/by-name/cl/cling/package.nix
@@ -174,6 +174,9 @@ stdenv.mkDerivation {
   pname = "cling";
   version = unwrapped.version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
   inherit unwrapped flags;
   inherit (unwrapped) meta;
@@ -185,7 +188,7 @@ stdenv.mkDerivation {
     runHook preBuild
 
     makeWrapper $unwrapped/bin/cling $out/bin/cling \
-      --add-flags "$flags"
+      --add-flags "''${flags[*]}"
 
     runHook postBuild
   '';
