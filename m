From: =?utf-8?q?Timoth=C3=A9e_Jourde?= <timjrd@netc.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc-controller: fixing missing icons (librsvg)
Date: Wed, 16 Sep 2020 17:29:43 +0000
Message-ID: <98116.patch.81c2d88d7a1d@nixpkgs.nixlore.dev>
In-Reply-To: <98116@nixpkgs.nixlore.dev>
References: <98116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98116/commits/81c2d88d7a1ddd5fb98f85009a3640e1bd1b3a74
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/sc-controller/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
index 4de6e54cd5fb..29264b4f61d3 100644
--- a/pkgs/misc/drivers/sc-controller/default.nix
+++ b/pkgs/misc/drivers/sc-controller/default.nix
@@ -34,9 +34,6 @@ buildPythonApplication rec {
 
   preFixup = ''
     gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
-    # gdk-pixbuf setup hook can not choose between propagated librsvg
-    # and our librsvg with GObject introspection.
-    GDK_PIXBUF_MODULE_FILE=$(echo ${librsvg}/lib/gdk-pixbuf-2.0/*/loaders.cache)
   '';
 
   postFixup = ''
