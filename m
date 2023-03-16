From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] rPackages.purrr: patch configure shebang
Date: Thu, 16 Mar 2023 21:23:24 +0000
Message-ID: <221546.patch.a10887cb3fd7@nixpkgs.nixlore.dev>
In-Reply-To: <221546@nixpkgs.nixlore.dev>
References: <221546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221546/commits/a10887cb3fd7087c006b91197b6eb2b8730eebeb
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7c67bbd2f2c6..0966c96cbde1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -970,6 +970,10 @@ let
       preConfigure = "patchShebangs configure";
     });
 
+    purrr = old.purrr.overrideAttrs (attrs: {
+      patchPhase = "patchShebangs configure";
+    });
+
     RcppArmadillo = old.RcppArmadillo.overrideAttrs (attrs: {
       patchPhase = "patchShebangs configure";
     });
