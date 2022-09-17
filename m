From: "Vaci Koblizek" <vaci.koblizek@auguration.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aeron: init at 1.40.0
Date: Sat, 17 Sep 2022 14:03:38 +0000
Message-ID: <191663.patch.0bd30377b221@nixpkgs.nixlore.dev>
In-Reply-To: <191663@nixpkgs.nixlore.dev>
References: <191663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191663/commits/0bd30377b221655e7ff1bc51b18090baf47b002e
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aeron messaging system
---
 maintainers/maintainer-list.nix |   6 ++
 pkgs/servers/aeron/default.nix  | 169 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |   2 +
 3 files changed, 177 insertions(+)
 create mode 100644 pkgs/servers/aeron/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3db5bdef519f..ce01f63a8631 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15662,6 +15662,12 @@
     github = "deviant";
     githubId = 68829907;
   };
+  vaci = {
+    email = "vaci@vaci.org";
+    github = "vaci";
+    githubId = 6882568;
+    name = "Vaci";
+  };
   vaibhavsagar = {
     email = "vaibhavsagar@gmail.com";
     matrix = "@vaibhavsagar:matrix.org";
diff --git a/pkgs/servers/aeron/default.nix b/pkgs/servers/aeron/default.nix
new file mode 100644
index 000000000000..9476ef509234
--- /dev/null
+++ b/pkgs/servers/aeron/default.nix
@@ -0,0 +1,169 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  jdk11,
+  gradle,
+  makeWrapper,
+  perl,
+  writeText
+}:
+
+let
+  pname = "aeron";
+  version = "1.40.0";
+
+  src = fetchFromGitHub {
+    owner = "real-logic";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-4C5YofA/wxwa7bfc6IqsDrw8CLQWKoVBCIe8Ec7ifAg=";
+  };
+
+  deps = stdenv.mkDerivation {
+    name = "${pname}-deps";
+    inherit src;
+
+    nativeBuildInputs = [
+      gradle
+      jdk11
+      perl
+    ];
+
+    buildPhase = ''
+      export GRADLE_USER_HOME=$(mktemp -d);
+      gradle \
+          --no-daemon \
+        build \
+          -Dorg.gradle.java.home="${jdk11.home}" \
+          -x test \
+          -x checkstyleMain \
+          -x checkstyleGenerated \
+          -x checkstyleGeneratedTest \
+          -x checkstyleMain \
+          -x checkstyleTest
+    '';
+
+    # Mavenize dependency paths
+    # e.g. org.codehaus.groovy/groovy/2.4.0/{hash}/groovy-2.4.0.jar -> org/codehaus/groovy/groovy/2.4.0/groovy-2.4.0.jar
+    installPhase = ''
+      find "$GRADLE_USER_HOME/caches/modules-2" -type f -regex '.*\.\(jar\|pom\)' \
+        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
+        | sh
+      ln -s "$out/com/squareup/okio/okio/2.10.0/okio-jvm-2.10.0.jar" "$out/com/squareup/okio/okio/2.10.0/okio-2.10.0.jar"
+    '';
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-QRL3y7HF6/pWsC5MbtIqhZ4HR8jcWtQG6x9kajeoNMY=";
+  };
+
+  # Point to our local deps repo
+  gradleInit = writeText "init.gradle" ''
+    settingsEvaluated { settings ->
+      settings.pluginManagement {
+        repositories {
+          clear()
+          maven { url '${deps}' }
+        }
+      }
+    }
+    gradle.projectsLoaded {
+      rootProject.allprojects {
+        repositories {
+          clear()
+          maven { url '${deps}' }
+        }
+      }
+    }
+  '';
+
+  # replace buildSrc
+  buildSrc = writeText "build.gradle" ''
+    repositories {
+      clear()
+      maven { url '${deps}' }
+    }
+
+    dependencies {
+      implementation 'org.asciidoctor:asciidoctorj:2.5.5'
+      implementation 'org.eclipse.jgit:org.eclipse.jgit:5.13.1.202206130422-r'
+    }
+  '';
+
+in stdenv.mkDerivation rec {
+
+  inherit pname src version;
+
+  buildInputs = [
+    jdk11
+  ];
+
+  nativeBuildInputs = [
+    gradle
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export GRADLE_USER_HOME=$(mktemp -d)
+    cp ${buildSrc} ./buildSrc/build.gradle
+
+    gradle -PVERSION=${version} \
+        --offline \
+        --no-daemon \
+        --init-script "${gradleInit}" \
+      build \
+        -Dorg.gradle.java.home="${jdk11.home}" \
+        -x test \
+        -x checkstyleMain \
+        -x checkstyleGenerated \
+        -x checkstyleGeneratedTest \
+        -x checkstyleMain \
+        -x checkstyleTest
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D --mode=0444 --target-directory="$out/share/java" \
+      "./aeron-all/build/libs/aeron-all-${version}.jar" \
+      "./aeron-agent/build/libs/aeron-agent-${version}.jar" \
+      "./aeron-archive/build/libs/aeron-archive-${version}.jar" \
+      "./aeron-client/build/libs/aeron-client-${version}.jar"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper "${jdk11}/bin/java" "$out/bin/${pname}-stat" \
+      --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
+      --add-flags "-cp $out/share/java/aeron-all-${version}.jar io.aeron.samples.AeronStat"
+
+    makeWrapper "${jdk11}/bin/java" "$out/bin/${pname}-archiving-media-driver" \
+      --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
+      --add-flags "-cp $out/share/java/aeron-all-${version}.jar io.aeron.archive.ArchivingMediaDriver"
+
+    makeWrapper "${jdk11}/bin/java" "$out/bin/${pname}-archive-tool" \
+      --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
+      --add-flags "-cp $out/share/java/aeron-all-${version}.jar io.aeron.archive.ArchiveTool"
+
+    makeWrapper "${jdk11}/bin/java" "$out/bin/${pname}-logging-agent" \
+      --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
+      --add-flags "-cp $out/share/java/aeron-all-${version}.jar io.aeron.agent.DynamicLoggingAgent"
+
+    makeWrapper "${jdk11}/bin/java" "$out/bin/${pname}-cluster-tool" \
+      --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
+      --add-flags "-cp $out/share/java/aeron-all-${version}.jar io.aeron.cluster.ClusterTool"
+  '';
+
+  meta = with lib; {
+    description = "Low-latency messaging library";
+    homepage = "https://aeron.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.vaci ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22049bd8762b..5478073b06a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17180,6 +17180,8 @@ with pkgs;
 
   adtool = callPackage ../tools/admin/adtool { };
 
+  aeron = callPackage ../servers/aeron { };
+
   inherit (callPackage ../development/tools/alloy { })
     alloy5
     alloy6
