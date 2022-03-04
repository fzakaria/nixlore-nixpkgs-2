From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kafdrop: init at 3.29.0
Date: Fri, 04 Mar 2022 09:55:23 +0000
Message-ID: <162742.patch.d65b49ba7c1d@nixpkgs.nixlore.dev>
In-Reply-To: <162742@nixpkgs.nixlore.dev>
References: <162742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162742/commits/d65b49ba7c1d35b12121c5e1e9148e99c816cc62
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/kafdrop/default.nix            | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/tools/misc/kafdrop/default.nix

diff --git a/pkgs/development/tools/misc/kafdrop/default.nix b/pkgs/development/tools/misc/kafdrop/default.nix
new file mode 100644
index 000000000000..bc734d909319
--- /dev/null
+++ b/pkgs/development/tools/misc/kafdrop/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, maven, fetchFromGitHub, makeWrapper, jre, lib }:
+let
+  version = "3.29.0";
+
+  src = fetchFromGitHub {
+    owner = "obsidiandynamics";
+    repo = "kafdrop";
+    rev = "${version}";
+    sha256 = "sha256-38ysop/WcV+eHJCdzryTZOdtik6vfSfS5hy5RYRfAFw=";
+  };
+
+  deps = stdenv.mkDerivation {
+    name = "kafdrop-${version}-deps";
+    inherit src;
+    buildInputs = [ maven ];
+    buildPhase = ''
+       mvn package -Dmaven.repo.local=$out
+    '';
+    installPhase = ''
+    find $out -type f \
+      -name \*.lastUpdated -or \
+      -name resolver-status.properties -or \
+      -name _remote.repositories \
+      -delete
+  '';
+    dontFixup = true;
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-dTPxk1CuLENJGSAN9RML0DKaRqliFpWgtFuP9XE2nHc=";
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "kafdrop";
+  inherit version;
+  inherit src;
+  buildInputs = [ maven makeWrapper ];
+  buildPhase = ''
+    echo "Using repository ${deps}"
+    mvn --offline -Dmaven.repo.local=${deps} package;
+  '';
+  installPhase =''
+    mkdir -p $out/bin
+    mkdir -p $out/share/java
+    mv target/${pname}-${version}.jar $out/share/java/
+    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+      --add-flags "-jar $out/share/java/${pname}-${version}.jar"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/obsidiandynamics/kafdrop";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ heph2 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 048df57d6a2c..0d2d18a1ad4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15160,6 +15160,8 @@ with pkgs;
 
   k2tf = callPackage ../development/tools/misc/k2tf { };
 
+  kafdrop = callPackage ../development/tools/misc/kafdrop { };
+
   kafka-delta-ingest = callPackage ../development/tools/kafka-delta-ingest { };
 
   kati = callPackage ../development/tools/build-managers/kati { };
