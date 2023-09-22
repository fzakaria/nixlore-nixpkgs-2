From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] spark: remove 3.2.4
Date: Fri, 22 Sep 2023 17:52:42 +0000
Message-ID: <256737.patch.a6ddad641da5@nixpkgs.nixlore.dev>
In-Reply-To: <256737@nixpkgs.nixlore.dev>
References: <256737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256737/commits/a6ddad641da57aa4985777185324245c5bea11be
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/spark/default.nix | 9 +--------
 pkgs/top-level/all-packages.nix                        | 2 +-
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index 0d5d2c1e4eb9..bd10b78c1f6a 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -30,7 +30,7 @@ let
         mv * $out/
         for n in $(find $out/bin -type f -executable ! -name "find-spark-home"); do
           wrapProgram "$n" --set JAVA_HOME "${jdk}" \
-            --run "[ -z SPARK_DIST_CLASSPATH ] && export SPARK_DIST_CLASSPATH=$(${finalAttrs.hadoop}/bin/hadoop classpath)" \
+            --run "[ -z $SPARK_DIST_CLASSPATH ] && export SPARK_DIST_CLASSPATH=$(${finalAttrs.hadoop}/bin/hadoop classpath)" \
             ${lib.optionalString RSupport ''--set SPARKR_R_SHELL "${R}/bin/R"''} \
             --prefix PATH : "${
               lib.makeBinPath (
@@ -79,11 +79,4 @@ in
     hash = "sha256-YtHxRYTwrwSle3UpFjRSwKcnLFj2m9/zLBENH/HVzuM=";
     pysparkPython = python310;
   };
-  spark_3_2 = spark rec {
-    pname = "spark";
-    version = "3.2.4";
-    hash = "sha256-xL4W+dTWbvmmncq3/8iXmhp24rp5SftvoRfkTyxCI8E=";
-    pysparkPython = python310;
-    extraMeta.knownVulnerabilities = [ "CVE-2023-22946" ];
-  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e79acec4e321..08f7ce098e55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18111,7 +18111,7 @@ with pkgs;
   smiley-sans = callPackage ../data/fonts/smiley-sans { };
 
   inherit (callPackages ../applications/networking/cluster/spark { })
-    spark_3_5 spark_3_4 spark_3_3 spark_3_2;
+    spark_3_5 spark_3_4 spark_3_3;
   spark3 = spark_3_5;
   spark = spark3;
 
