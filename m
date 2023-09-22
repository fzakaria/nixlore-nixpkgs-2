From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] spark: remove with; to avoid ambiguity
Date: Fri, 22 Sep 2023 17:52:43 +0000
Message-ID: <256737.patch.fefde6c13541@nixpkgs.nixlore.dev>
In-Reply-To: <256737@nixpkgs.nixlore.dev>
References: <256737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256737/commits/fefde6c13541500dcd85c56f3900d757808a5d06
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/spark/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index bd10b78c1f6a..3d6c620cb938 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -22,20 +22,20 @@ let
         inherit (finalAttrs) hash;
       };
       nativeBuildInputs = [ makeWrapper ];
-      buildInputs = [ finalAttrs.jdk finalAttrs.pysparkPython ]
-        ++ lib.optional RSupport R;
+      buildInputs = with finalAttrs; [ jdk pysparkPython ]
+        ++ lib.optional RSupport finalAttrs.R;
 
-      installPhase = with finalAttrs; ''
+      installPhase = ''
         mkdir -p "$out/opt"
         mv * $out/
         for n in $(find $out/bin -type f -executable ! -name "find-spark-home"); do
-          wrapProgram "$n" --set JAVA_HOME "${jdk}" \
+          wrapProgram "$n" --set JAVA_HOME "${finalAttrs.jdk}" \
             --run "[ -z $SPARK_DIST_CLASSPATH ] && export SPARK_DIST_CLASSPATH=$(${finalAttrs.hadoop}/bin/hadoop classpath)" \
-            ${lib.optionalString RSupport ''--set SPARKR_R_SHELL "${R}/bin/R"''} \
+            ${lib.optionalString RSupport ''--set SPARKR_R_SHELL "${finalAttrs.R}/bin/R"''} \
             --prefix PATH : "${
               lib.makeBinPath (
-                [ pysparkPython ] ++
-                (lib.optionals RSupport [ R ])
+                [ finalAttrs.pysparkPython ] ++
+                (lib.optionals RSupport [ finalAttrs.R ])
               )}"
         done
         ln -s ${finalAttrs.hadoop} "$out/opt/hadoop"
