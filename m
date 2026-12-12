From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tabby-agent: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:51:39 +0000
Message-ID: <601573.patch.9311d7b2ea4a@nixpkgs.nixlore.dev>
In-Reply-To: <601573@nixpkgs.nixlore.dev>
References: <601573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601573/commits/9311d7b2ea4a8962acb6f57bed6ea230b0e3d768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby-agent/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tabby-agent/package.nix b/pkgs/by-name/ta/tabby-agent/package.nix
index f53f6d877d11..017964142b45 100644
--- a/pkgs/by-name/ta/tabby-agent/package.nix
+++ b/pkgs/by-name/ta/tabby-agent/package.nix
@@ -20,14 +20,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OeHRJOg7UEOVBG7jTUGCpiuKZI0Jj7Gl7QDKpsjX5Bc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    nodejs
     pnpmConfigHook
     pnpm_11
     wrapGAppsHook3
   ];
 
   buildInputs = [
-    nodejs
+    nodejs # Shebangs of dist/node/index.js and dist/browser/index.mjs
   ];
 
   buildPhase = ''
