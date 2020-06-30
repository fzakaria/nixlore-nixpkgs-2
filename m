From: "Sam Parkinson" <sam@sam.today>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulsar: init at 2.6.0
Date: Tue, 30 Jun 2020 13:09:03 +0000
Message-ID: <91837.patch.46cae93273d1@nixpkgs.nixlore.dev>
In-Reply-To: <91837@nixpkgs.nixlore.dev>
References: <91837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91837/commits/46cae93273d165774967792f46d2a71ac9f6d57b
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulsar/default.nix | 34 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/servers/pulsar/default.nix

diff --git a/pkgs/servers/pulsar/default.nix b/pkgs/servers/pulsar/default.nix
new file mode 100644
index 000000000000..2cdac8160cb8
--- /dev/null
+++ b/pkgs/servers/pulsar/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, jre, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "pulsar";
+  version = "2.6.0";
+
+  src = fetchurl {
+    url = "mirror://apache/pulsar/${pname}-${version}/apache-${pname}-${version}-bin.tar.gz";
+    sha256 = "0979nvv018brgyc3mn71sbm7yxxbid112lv85y5b8xh58vj96psv";
+  };
+
+  buildInputs = [ makeWrapper jre ];
+
+  phases = ["unpackPhase" "installPhase"];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R bin instances lib conf $out
+    patchShebangs $out/bin
+    for i in $out/bin/*; do
+      if [ -f $i ]; then
+        wrapProgram $i --set JAVA_HOME "${jre}"
+      fi
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://pulsar.apache.org";
+    description = "An open-source distributed pub-sub messaging system, part of the Apache Software Foundation";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ samdroid-apps ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d380d480e3a..1367db4e3cfd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16498,6 +16498,8 @@ in
 
   zookeeper_mt = callPackage ../development/libraries/zookeeper_mt { };
 
+  pulsar = callPackage ../servers/pulsar { };
+
   xqilla = callPackage ../development/tools/xqilla { };
 
   xquartz = callPackage ../servers/x11/xquartz { };
