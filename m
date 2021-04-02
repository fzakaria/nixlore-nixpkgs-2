From: "critbase" <12738442+critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kotlin-language-server: init at 1.1.1
Date: Fri, 02 Apr 2021 18:41:19 +0000
Message-ID: <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
In-Reply-To: <118348@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348/commits/82af88c108f45828ddffc006dd5a21fc8ce9cebc
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/kotlin-language-server/default.nix  | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/development/tools/kotlin-language-server/default.nix

diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
new file mode 100644
index 000000000000..01bac0a3cb33
--- /dev/null
+++ b/pkgs/development/tools/kotlin-language-server/default.nix
@@ -0,0 +1,78 @@
+{ lib, writeText, stdenv, fetchFromGitHub, jdk11, gradle, perl, kotlin, unzip
+, makeWrapper }:
+
+let
+  version = "1.1.1";
+  src = fetchFromGitHub {
+    owner = "fwcd";
+    repo = "kotlin-language-server";
+    rev = version;
+    sha256 = "4z6rpu3FYQRLNYeDo3NvTGTrV2/CMzUvQ+X3ZGNqszc=";
+  };
+  gradleCommand =
+    "gradle --no-daemon -Porg.gradle.java.installations.auto-download=false -Dorg.gradle.java.home=${jdk11.home}";
+  deps = stdenv.mkDerivation {
+    name = "kotlin-language-server-deps";
+    inherit src;
+    nativeBuildInputs = [ kotlin jdk11 gradle perl ];
+    buildPhase = ''
+      export GRADLE_USER_HOME=$(mktemp -d)
+      ${gradleCommand} jar
+    '';
+    installPhase = ''
+      find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
+        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
+        | sh
+    '';
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "0skHvaLiU8Vj/9UHsgIBF16Wfx3vPSmE6hQ7bRbF78E=";
+  };
+
+  gradleInit = writeText "init.gradle" ''
+    logger.lifecycle 'Replacing Maven repositories with ${deps}...'
+
+    allprojects {
+      repositories {
+        maven { url "${deps}" }
+      }
+    }
+
+    settingsEvaluated { settings ->
+      settings.pluginManagement {
+        repositories {
+          maven { url "${deps}" }
+        }
+      }
+    }
+  '';
+in stdenv.mkDerivation rec {
+  pname = "kotlin-language-server";
+  inherit version;
+  inherit src;
+
+  nativeBuildInputs = [ jdk11 gradle kotlin unzip makeWrapper ];
+  buildInputs = [ jdk11 kotlin ];
+  buildPhase = ''
+    export GRADLE_USER_HOME=$(mktemp -d);
+    ${gradleCommand} --offline --init-script ${gradleInit} :server:distTar
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib,share}
+    tar -xvf server/build/distributions/server-${version}.tar
+
+    install  server-${version}/bin/* $out/bin
+    install  server-${version}/lib/* $out/lib
+    install  server-${version}/licenseReport.html $out/share
+  '';
+
+  meta = with lib; {
+    description =
+      "Intelligent Kotlin support for any editor/IDE using the Language Server Protocol";
+    homepage = "https://github.com/fwcd/kotlin-language-server";
+    license = licenses.mit;
+    maintainers = [ maintainers.critbase ];
+    platforms = platforms.all;
+  };
+}
