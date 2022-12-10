From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spdx-to-osv: init at 0.1.0
Date: Sat, 10 Dec 2022 11:33:04 +0000
Message-ID: <205447.patch.9f074c5d046e@nixpkgs.nixlore.dev>
In-Reply-To: <205447@nixpkgs.nixlore.dev>
References: <205447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205447/commits/9f074c5d046ebc387573cae001295968fca8b799
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/spdx-to-osv/default.nix | 64 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/tools/security/spdx-to-osv/default.nix

diff --git a/pkgs/tools/security/spdx-to-osv/default.nix b/pkgs/tools/security/spdx-to-osv/default.nix
new file mode 100644
index 000000000000..a0c1b73ccaa4
--- /dev/null
+++ b/pkgs/tools/security/spdx-to-osv/default.nix
@@ -0,0 +1,64 @@
+{ stdenv, lib, fetchFromGitHub, makeWrapper, jre, maven }:
+
+let
+  pname = "spdx-to-osv";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "spdx";
+    repo = "spdx-to-osv";
+    rev = "v${version}";
+    sha256 = "tC79cIHsSyYQ5qtqmxS7352F8cpHXhdKDSb4mEIYa30=";
+  };
+
+  repository = stdenv.mkDerivation {
+    name = "${pname}-${version}-repository";
+    inherit src;
+
+    buildInputs = [ maven ];
+
+    buildPhase = ''
+      mvn package -Dmaven.repo.local=$out
+    '';
+
+    installPhase = ''
+      find $out -type f \
+        -name \*.lastUpdated -or \
+        -name resolver-status.properties -or \
+        -name _remote.repositories \
+        -delete
+    '';
+
+    dontFixup = true;
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-sgzt280FmPEgD3dpOM/jmjp4uh0rCOs00qstS1TExSo=";
+  };
+in stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ maven ];
+
+  # Tests are requiring Internet access.
+  buildPhase = ''
+    mvn --offline -Dmaven.repo.local=${repository} package -Dmaven.test.skip
+  '';
+
+  installPhase = ''
+    install -D \
+      target/${pname}-${version}-jar-with-dependencies.jar \
+      $out/share/${pname}-${version}.jar
+
+    mkdir $out/bin
+    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+      --add-flags "-jar $out/share/${pname}-${version}.jar"
+  '';
+
+  meta = with lib; {
+    description = "Produce an Open Source Vulnerability JSON file based on information in an SPDX document";
+    homepage = "https://github.com/spdx/spdx-to-osv";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ oxzi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 726b157b81c9..a13cc0e3a4f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1449,6 +1449,8 @@ with pkgs;
 
   smbscan = callPackage ../tools/security/smbscan { };
 
+  spdx-to-osv  = callPackage ../tools/security/spdx-to-osv { };
+
   spectre-cli = callPackage ../tools/security/spectre-cli { };
 
   steamtinkerlaunch = callPackage ../tools/games/steamtinkerlaunch {};
