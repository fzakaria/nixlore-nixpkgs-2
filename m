From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hfst: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:12:01 +0000
Message-ID: <601519.patch.258080675196@nixpkgs.nixlore.dev>
In-Reply-To: <601519@nixpkgs.nixlore.dev>
References: <601519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601519/commits/2580806751960319fc83f64ad13d507065777b49
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hf/hfst/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hf/hfst/package.nix b/pkgs/by-name/hf/hfst/package.nix
index 438beb5e29d0..1e03e8a15592 100644
--- a/pkgs/by-name/hf/hfst/package.nix
+++ b/pkgs/by-name/hf/hfst/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-inDLCRiFTLhZTbxBN4/6WCoDvkqgfhlarhtRy17Zdw4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     bison
@@ -44,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-all-tools"
     "--with-foma-upstream=true"
+    # Host icu-config, which is not on PATH; the pkg-config fallback misses libicuuc
+    "ICU_CONFIG=${lib.getDev icu}/bin/icu-config"
   ];
 
   meta = {
