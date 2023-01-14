From: "Kevin Puetz" <puetzk@puetzk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassrpc: use dontUnpack instead of placeholder unpackCmd/sourceRoot
Date: Sat, 14 Jan 2023 00:06:11 +0000
Message-ID: <210596.patch.d5406d319dc1@nixpkgs.nixlore.dev>
In-Reply-To: <210596@nixpkgs.nixlore.dev>
References: <210596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210596/commits/d5406d319dc1f7257b6172e20f02f58ce83d0ea7
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/keepass-plugins/keepassrpc/default.nix       | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/keepass-plugins/keepassrpc/default.nix b/pkgs/applications/misc/keepass-plugins/keepassrpc/default.nix
index cbcb88b9d1a8..2690db2d9fbf 100644
--- a/pkgs/applications/misc/keepass-plugins/keepassrpc/default.nix
+++ b/pkgs/applications/misc/keepass-plugins/keepassrpc/default.nix
@@ -18,17 +18,10 @@ let
       maintainers = with maintainers; [ mjanczyk svsdep mgregoire ];
     };
 
-    pluginFilename = "KeePassRPC.plgx";
-
-    unpackCmd = ''
-      mkdir deps/
-      cp -p $src deps/$pluginFilename
-    '';
-    sourceRoot = "deps";
-
+    dontUnpack = true;
     installPhase = ''
       mkdir -p $out/lib/dotnet/keepass/
-      cp $pluginFilename $out/lib/dotnet/keepass/$pluginFilename
+      cp $src $out/lib/dotnet/keepass/
     '';
   };
 in
