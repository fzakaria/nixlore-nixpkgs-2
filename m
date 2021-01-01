From: "Gurjeet Singh" <gurjeet@singh.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Incorporated review comments from Pull Request #108109
Date: Fri, 01 Jan 2021 10:00:21 +0000
Message-ID: <108109.patch.44de28c95d07@nixpkgs.nixlore.dev>
In-Reply-To: <108109@nixpkgs.nixlore.dev>
References: <108109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108109/commits/44de28c95d079073295e341456921a730deb096a
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f969c7933058..598ca68e3554 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24695,7 +24695,7 @@ in
     gtk3 = if stdenv.isDarwin then gtk3-x11 else gtk3;
   });
 
-  vim_darwin = (vim_configurable.override {
+  vim-darwin = (vim_configurable.override {
     config = {
       vim = {
         gui = "none";
@@ -24703,9 +24703,9 @@ in
       };
     };
   }).overrideAttrs (oldAttrs: rec {
-    pname = "vim_darwin";
+    pname = "vim-darwin";
     meta = {
-      platforms = [ "x86_64-darwin" ];
+      platforms = stdenv.lib.platforms.darwin;
     };
   });
 
