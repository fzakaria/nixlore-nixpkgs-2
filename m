From: "novenary" <streetwalkermc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dxvk: fix DLL override setup
Date: Sun, 12 Mar 2023 12:54:03 +0000
Message-ID: <220824.patch.2fc61b77cfac@nixpkgs.nixlore.dev>
In-Reply-To: <220824@nixpkgs.nixlore.dev>
References: <220824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220824/commits/2fc61b77cfacf8651112a5b2320e598f7946b1ca
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`basename srcpath` simply prints "srcpath" which results in a single DLL
override for srcpath.dll to be installed... clearly not what we want.
---
 pkgs/misc/dxvk/setup_dxvk.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/dxvk/setup_dxvk.sh b/pkgs/misc/dxvk/setup_dxvk.sh
index 8fadb264fd3d..ccd5d54d0892 100644
--- a/pkgs/misc/dxvk/setup_dxvk.sh
+++ b/pkgs/misc/dxvk/setup_dxvk.sh
@@ -261,5 +261,5 @@ done
 
 for srcpath in "${!paths[@]}"; do
     ${action}_file "$srcpath" "${paths["$srcpath"]}"
-    ${action}_override "$(basename srcpath)"
+    ${action}_override "$(basename "$srcpath" .dll)"
 done
