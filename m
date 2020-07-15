From: "Michael Maclean" <michael@mgdm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] structurizr-cli: init at 1.3.1
Date: Wed, 15 Jul 2020 15:15:30 +0000
Message-ID: <93188.patch.14c243e99d06@nixpkgs.nixlore.dev>
In-Reply-To: <93188@nixpkgs.nixlore.dev>
References: <93188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93188/commits/14c243e99d06e47668c7d3d62533263003b674aa
X-GitHub-Login: bbcmgdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/structurizr-cli/default.nix         | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/tools/structurizr-cli/default.nix

diff --git a/pkgs/development/tools/structurizr-cli/default.nix b/pkgs/development/tools/structurizr-cli/default.nix
new file mode 100644
index 000000000000..c4d10437b2de
--- /dev/null
+++ b/pkgs/development/tools/structurizr-cli/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchFromGitHub, gradle, jdk }:
+
+let
+  pname = "structurizr-cli";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "structurizr";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "113pkdasdymm4cah92d51ddhk4n3sczh8hb6z97bd3rb1pv55zl1";
+  };
+
+  deps = stdenv.mkDerivation {
+    name = "${pname}-deps";
+    inherit src version;
+
+    nativeBuildInputs = [ gradle jdk ];
+
+    buildPhase = ''
+      export GRADLE_USER_HOME=$(mktemp -d)
+      gradle --no-daemon bootJar
+    '';
+
+    installPhase = ''
+        mkdir -p $out/modules-2
+        cp -R $GRADLE_USER_HOME/caches/modules-2 $out
+    '';
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "1yrj33j70vmd84n3yc4l3wxz9b2p7bimq6hw94s7sih1a7zac3pn";
+  };
+
+in stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [ gradle jdk ];
+
+  buildPhase = ''
+    export GRADLE_USER_HOME=$(mktemp -d)
+    export GRADLE_RO_DEP_CACHE=${deps}
+    echo $GRADLE_RO_DEP_CACHE
+    gradle --offline --no-daemon --info bootJar
+  '';
+
+  installPhase = ''
+    mkdir $out $out/bin
+    cp build/libs/structurizr-cli-${version}.jar $out/bin
+    cp etc/structurizr.sh $out/bin/structurizr
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Command line tool for Structurizr";
+    longDescription = ''
+      A command line utility for Structurizr, which supports pushing and pulling from a
+      Structurizr workspace, and exporting diagrams to PlantUML, Mermaid, and WebSequenceDiagrams
+    '';
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ mgdm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5e9837455ea..83fcfbb8c81e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6850,6 +6850,8 @@ in
 
   storebrowse = callPackage ../tools/system/storebrowse { };
 
+  structurizr-cli = callPackage ../development/tools/structurizr { };
+
   stubby = callPackage ../tools/networking/stubby { };
 
   syntex = callPackage ../tools/graphics/syntex {};
