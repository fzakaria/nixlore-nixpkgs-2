From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cloc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:09:52 +0000
Message-ID: <601582.patch.8a2dbc494cff@nixpkgs.nixlore.dev>
In-Reply-To: <601582@nixpkgs.nixlore.dev>
References: <601582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601582/commits/8a2dbc494cffcc6843fc84bd9dd2170af35ee1ba
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloc/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloc/package.nix b/pkgs/by-name/cl/cloc/package.nix
index 40801c3774bb..c24400a6e13c 100644
--- a/pkgs/by-name/cl/cloc/package.nix
+++ b/pkgs/by-name/cl/cloc/package.nix
@@ -24,7 +24,13 @@ stdenv.mkDerivation {
     sourceRoot=$(echo */Unix)
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    perlPackages.perl # podchecker and pod2man
+  ];
   buildInputs = with perlPackages; [
     perl
     AlgorithmDiff
