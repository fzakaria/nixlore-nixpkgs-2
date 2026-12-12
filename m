From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cgminer: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:33:24 +0000
Message-ID: <601560.patch.d3daf6e32fe2@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560/commits/d3daf6e32fe2463f7f20d1c46a5dfc6f3b220921
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212223324.FGpz6r3sFw9zU2OestyojDj2QvAjYA6HvaVv-k0s_YA@z>

---
 pkgs/by-name/cg/cgminer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgminer/package.nix b/pkgs/by-name/cg/cgminer/package.nix
index 19d1e5f0cab3..624634baa639 100644
--- a/pkgs/by-name/cg/cgminer/package.nix
+++ b/pkgs/by-name/cg/cgminer/package.nix
@@ -28,13 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0l1ms3nxnjzh4mpiadikvngcr9k3jnjqy3yna207za0va0c28dj5";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoconf
     automake
+    libtool
   ];
   buildInputs = [
-    libtool
     curl
     ncurses
     ocl-icd
