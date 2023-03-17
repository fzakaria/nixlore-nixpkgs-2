From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rPackages.purrr: patch configure shebang
Date: Fri, 17 Mar 2023 10:04:30 +0000
Message-ID: <221625.patch.a10887cb3fd7@nixpkgs.nixlore.dev>
In-Reply-To: <221625@nixpkgs.nixlore.dev>
References: <221625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221625/commits/a10887cb3fd7087c006b91197b6eb2b8730eebeb
X-GitHub-Login: savyajha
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
