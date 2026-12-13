From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: pass python packages to buildPythonPath
Date: Sun, 13 Dec 2026 05:27:22 +0000
Message-ID: <601697.patch.fae2645a7789@nixpkgs.nixlore.dev>
In-Reply-To: <601697@nixpkgs.nixlore.dev>
References: <601697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601697/commits/fae2645a7789cec8bcec0ca8d6ed01555a68638e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claws-mail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index f078c748baf5..5f51a0e88df8 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -339,7 +339,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   preFixup = ''
-    buildPythonPath "$out $pythonPkgs"
+    buildPythonPath "$out ${toString pythonPkgs}"
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share" --prefix PYTHONPATH : "$program_PYTHONPATH")
   '';
 
