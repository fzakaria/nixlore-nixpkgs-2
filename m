From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: add schemes "with docs"
Date: Sat, 05 Aug 2023 18:03:44 +0000
Message-ID: <247364.patch.0a130920c357@nixpkgs.nixlore.dev>
In-Reply-To: <247364@nixpkgs.nixlore.dev>
References: <247364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247364/commits/0a130920c357dd407d32a4b162d9e9dfff25a04e
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 8dff1469a90d..d65e7759a1e3 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -648,24 +648,26 @@ in
             fdl13Only free gfl gpl1Only gpl2 gpl2Plus gpl3 gpl3Plus isc knuth lgpl2 lgpl21 lgpl3 lppl1 lppl12 lppl13a
             lppl13c mit ofl publicDomain x11];
         };
-      in recurseIntoAttrs (
-      mapAttrs
-        (pname: attrs:
+      in recurseIntoAttrs (foldl mergeAttrs { } (map
+      (withDocs: mapAttrs'
+        (pname: attrs: nameValuePair (pname + lib.optionalString withDocs "-with-docs") (
           addMetaAttrs rec {
-            description = "TeX Live environment for ${pname}";
+            description = "TeX Live environment for ${pname}" + lib.optionalString withDocs " (with documentation)";
             platforms = lib.platforms.all;
             maintainers = with lib.maintainers;  [ veprbl ];
             license = licenses.${pname};
           }
-          (combine {
+          (combine ({
             ${pname} = attrs;
-            extraName = "combined" + lib.removePrefix "scheme" pname;
+            extraName = "combined" + lib.removePrefix "scheme" pname + lib.optionalString withDocs "-with-docs";
             extraVersion = with version; if final then "-final" else ".${year}${month}${day}";
-          })
-        )
+          } // lib.optionalAttrs withDocs {
+            pkgFilter = pkg: pkg.tlType == "run" || pkg.tlType == "bin" || pkg.tlType == "doc" || pkg.pname == "core";
+          }))
+        ))
         { inherit (tl)
             scheme-basic scheme-context scheme-full scheme-gust scheme-infraonly
             scheme-medium scheme-minimal scheme-small scheme-tetex;
         }
-    );
+    ) [ false true ]));
   }
