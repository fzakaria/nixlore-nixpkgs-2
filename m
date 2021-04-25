From: "Dusk Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] texlive: factor out `buildTexliveSchemeEnv`
Date: Sun, 25 Apr 2021 05:11:30 +0000
Message-ID: <120578.patch.ab8f52014a3a@nixpkgs.nixlore.dev>
In-Reply-To: <120578@nixpkgs.nixlore.dev>
References: <120578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120578/commits/ab8f52014a3a43ccb96f514ab073492ea6155994
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix | 43 +++++++++----------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index f3355d41bffc..599c58437e8d 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -221,29 +221,26 @@ in {
   in mapAttrs flattenTexlivePackage clean;
   # TODO: texlive.infra for web2c config?
 
+  buildTexliveSchemeEnv = let
+    inherit (lib) addMetaAttrs removePrefix;
+    inherit (self) combine;
+    snapshot = self.texliveSnapshot;
+  in pname: pkg:
+    addMetaAttrs {
+      description = "TeX Live environment for ${pname}";
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.veprbl ];
+    } (combine {
+      ${pname} = pkg;
+      extraName = "combined" + removePrefix "scheme" pname;
+      extraVersion = ".${snapshot.year}${snapshot.month}${snapshot.day}";
+    });
+
   # Pre-defined combined packages for TeX Live schemes,
   # to make nix-env usage more comfortable and build selected on Hydra.
-  combined = let
-    inherit (lib) addMetaAttrs mapAttrs removePrefix;
-    inherit (self) combine texlivePackages;
-    snapshot = self.texliveSnapshot;
-  in recurseIntoAttrs (
-    mapAttrs
-      (pname: attrs:
-        addMetaAttrs rec {
-          description = "TeX Live environment for ${pname}";
-          platforms = lib.platforms.all;
-          maintainers = [ lib.maintainers.veprbl ];
-        }
-        (combine {
-          ${pname} = attrs;
-          extraName = "combined" + removePrefix "scheme" pname;
-          extraVersion = ".${snapshot.year}${snapshot.month}${snapshot.day}";
-        })
-      )
-      { inherit (texlivePackages)
-          scheme-basic scheme-context scheme-full scheme-gust scheme-infraonly
-          scheme-medium scheme-minimal scheme-small scheme-tetex;
-      }
-  );
+  combined = recurseIntoAttrs (lib.mapAttrs self.buildTexliveSchemeEnv {
+    inherit (self.texlivePackages)
+      scheme-basic scheme-context scheme-full scheme-gust scheme-infraonly
+      scheme-medium scheme-minimal scheme-small scheme-tetex;
+  });
 }))
