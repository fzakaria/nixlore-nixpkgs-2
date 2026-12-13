From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libhubbub: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:21:25 +0000
Message-ID: <602046.patch.25aa88f7041e@nixpkgs.nixlore.dev>
In-Reply-To: <602046@nixpkgs.nixlore.dev>
References: <602046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602046/commits/25aa88f7041e3e65df01dff9fe9d92dcb6d652b7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhubbub/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhubbub/package.nix b/pkgs/by-name/li/libhubbub/package.nix
index f1bd24000aad..0d2ff430c396 100644
--- a/pkgs/by-name/li/libhubbub/package.nix
+++ b/pkgs/by-name/li/libhubbub/package.nix
@@ -18,11 +18,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-isHm9fPUjAUUHVk5FxlTQpDFnNAp78JJ60/brBAs1aU=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  buildInputs = [
+  nativeBuildInputs = [
     gperf
     perl
+    pkg-config
+  ];
+
+  buildInputs = [
     netsurf-buildsystem
     libparserutils
   ];
