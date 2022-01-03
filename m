From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kafdrop: init at 3.28.0
Date: Mon, 03 Jan 2022 12:05:43 +0000
Message-ID: <153317.patch.5a875c92ebd1@nixpkgs.nixlore.dev>
In-Reply-To: <153317@nixpkgs.nixlore.dev>
References: <153317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153317/commits/5a875c92ebd1ec98facd68ee3f34faf2f802eaab
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/kafdrop/default.nix            | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/misc/kafdrop/default.nix

diff --git a/pkgs/development/tools/misc/kafdrop/default.nix b/pkgs/development/tools/misc/kafdrop/default.nix
new file mode 100644
index 000000000000..69a1aa878c48
--- /dev/null
+++ b/pkgs/development/tools/misc/kafdrop/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, maven, fetchgit, makeWrapper, jre, lib }:
+let
+  version = "3.28.0";
+
+  src = fetchgit {
+    url = "https://github.com/obsidiandynamics/kafdrop.git";
+    rev = "d2f0bf10cce8e842dab7b8bcca27ac00b2752abb";
+    sha256 = "0jnkkchc2hqvsn7hhq9ayhnbl8wqby9mhmr7yrxakddy2rlwbgh1";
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
+    outputHash = "sha256-X67wCwxC1Z7H+vDUKPsjx8PGSm7O5JVA7/f9tvKobyA=";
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
+    mv target/${pname}-${version}-SNAPSHOT.jar $out/share/java/           
+    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+        --add-flags "-jar $out/share/java/${pname}-${version}-SNAPSHOT.jar"
+                '';
+
+  meta = with lib; {
+    homepage = "https://github.com/obsidiandynamics/kafdrop";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ heph2 ];
+  };
+}
