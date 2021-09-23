From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index: remove null check, build on hydra
Date: Thu, 23 Sep 2021 12:33:18 +0000
Message-ID: <139155.patch.3bfbe11864a3@nixpkgs.nixlore.dev>
In-Reply-To: <139155@nixpkgs.nixlore.dev>
References: <139155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139155/commits/3bfbe11864a3b363eb4e3f20ba1083cb19dbe33b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-index/wrapper.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix-index/wrapper.nix b/pkgs/tools/package-management/nix-index/wrapper.nix
index 2f2608fc7253..94611e74c2a5 100644
--- a/pkgs/tools/package-management/nix-index/wrapper.nix
+++ b/pkgs/tools/package-management/nix-index/wrapper.nix
@@ -1,8 +1,7 @@
 { lib, symlinkJoin, nix-index-unwrapped, makeWrapper, nix }:
 
-if nix == null then nix-index-unwrapped else
 symlinkJoin {
-  inherit (nix-index-unwrapped) name;
+  inherit (nix-index-unwrapped) name meta;
 
   paths = [ nix-index-unwrapped ];
 
@@ -12,8 +11,4 @@ symlinkJoin {
     wrapProgram $out/bin/nix-index \
       --prefix PATH : ${lib.makeBinPath [ nix ]}
   '';
-
-  meta = nix-index-unwrapped.meta // {
-    hydraPlatforms = [];
-  };
 }
