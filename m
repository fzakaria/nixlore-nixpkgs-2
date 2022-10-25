From: "Tobias Stenzel" <ts@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensearch: init at 2.3.0
Date: Tue, 25 Oct 2022 22:30:59 +0000
Message-ID: <197800.patch.016ea47a650c@nixpkgs.nixlore.dev>
In-Reply-To: <197800@nixpkgs.nixlore.dev>
References: <197800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197800/commits/016ea47a650ce50864f61516cb4ba1ea7c6c8c1f
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/opensearch/default.nix    | 59 +++++++++++++++++
 .../search/opensearch/opensearch-env.patch    | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 126 insertions(+)
 create mode 100644 pkgs/servers/search/opensearch/default.nix
 create mode 100644 pkgs/servers/search/opensearch/opensearch-env.patch

diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
new file mode 100644
index 000000000000..c37fab987a43
--- /dev/null
+++ b/pkgs/servers/search/opensearch/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, makeWrapper
+, substituteAll
+, jre_headless
+, util-linux
+, gnugrep
+, coreutils
+, zlib
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "opensearch";
+  version = "2.3.0";
+
+  src = fetchurl {
+    url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${version}/${pname}-${version}-linux-x64.tar.gz";
+    sha256 = "1jhhz6f58iz5l920avnp0aaai3lfqpqwymk447bjlbvd2arh0rb9";
+  };
+
+  patches = [
+    ./opensearch-env.patch
+  ];
+
+  jre = jre_headless;
+
+  postPatch = ''
+    substituteInPlace bin/opensearch \
+      --replace 'bin/opensearch-keystore' "$out/bin/opensearch-keystore"
+
+    substituteAllInPlace bin/opensearch-env
+
+    substituteInPlace bin/opensearch-cli --replace \
+      "OPENSEARCH_CLASSPATH=\"\$OPENSEARCH_CLASSPATH:\$OPENSEARCH_HOME/\$additional_classpath_directory/*\"" \
+      "OPENSEARCH_CLASSPATH=\"\$OPENSEARCH_CLASSPATH:$out/\$additional_classpath_directory/*\""
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jre_headless util-linux ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R bin config lib modules plugins $out
+
+    wrapProgram $out/bin/opensearch \
+      --prefix PATH : "${lib.makeBinPath [ util-linux coreutils gnugrep ]}"
+
+    chmod +x $out/bin/*
+  '';
+
+  meta = with lib; {
+    description = "Open Source, Distributed, RESTful Search Engine";
+    homepage = "https://opensearch.org";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dpausp shyim ];
+  };
+}
diff --git a/pkgs/servers/search/opensearch/opensearch-env.patch b/pkgs/servers/search/opensearch/opensearch-env.patch
new file mode 100644
index 000000000000..7658e1bec75a
--- /dev/null
+++ b/pkgs/servers/search/opensearch/opensearch-env.patch
@@ -0,0 +1,65 @@
+diff --git a/bin/opensearch-env b/bin/opensearch-env
+index 6fe703a73b2..727cdb27524 100644
+--- a/bin/opensearch-env
++++ b/bin/opensearch-env
+@@ -28,46 +28,13 @@ while [ -h "$SCRIPT" ] ; do
+   fi
+ done
+ 
+-# determine OpenSearch home; to do this, we strip from the path until we find
+-# bin, and then strip bin (there is an assumption here that there is no nested
+-# directory under bin also named bin)
+-OPENSEARCH_HOME=`dirname "$SCRIPT"`
+-
+-# now make OPENSEARCH_HOME absolute
+-OPENSEARCH_HOME=`cd "$OPENSEARCH_HOME"; pwd`
+-
+-while [ "`basename "$OPENSEARCH_HOME"`" != "bin" ]; do
+-  OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
+-done
+-OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
+-
+-# now set the classpath
+-OPENSEARCH_CLASSPATH="$OPENSEARCH_HOME/lib/*"
+-
+-# now set the path to java: OPENSEARCH_JAVA_HOME -> JAVA_HOME -> bundled JDK
+-if [ ! -z "$OPENSEARCH_JAVA_HOME" ]; then
+-  JAVA="$OPENSEARCH_JAVA_HOME/bin/java"
+-  JAVA_TYPE="OPENSEARCH_JAVA_HOME"
+-elif [ ! -z "$JAVA_HOME" ]; then
+-  JAVA="$JAVA_HOME/bin/java"
+-  JAVA_TYPE="JAVA_HOME"
+-else
+-  if [ $OS = "darwin" ]; then
+-    # macOS bundled Java
+-    JAVA="$OPENSEARCH_HOME/jdk.app/Contents/Home/bin/java"
+-  elif [ $OS = "freebsd" ]; then
+-    # using FreeBSD default java from ports if JAVA_HOME is not set
+-    JAVA="/usr/local/bin/java"
+-  else
+-    JAVA="$OPENSEARCH_HOME/jdk/bin/java"
+-  fi
+-  JAVA_TYPE="bundled jdk"
++if [ -z "$OPENSEARCH_HOME" ]; then
++    echo "You must set the OPENSEARCH_HOME var" >&2
++    exit 1
+ fi
+ 
+-if [ ! -x "$JAVA" ]; then
+-    echo "could not find java in $JAVA_TYPE at $JAVA" >&2
+-    exit 1
+-  fi
++OPENSEARCH_CLASSPATH="@out@/lib/*"
++JAVA="@jre@/bin/java"
+ 
+ # do not let JAVA_TOOL_OPTIONS slip in (as the JVM does by default)
+ if [ ! -z "$JAVA_TOOL_OPTIONS" ]; then
+@@ -117,7 +84,7 @@ if [[ "$OPENSEARCH_DISTRIBUTION_TYPE" == "docker" ]]; then
+   # contents, and setting an environment variable with the suffix _FILE to
+   # point to it. This can be used to provide secrets to a container, without
+   # the values being specified explicitly when running the container.
+-  source "$OPENSEARCH_HOME/bin/opensearch-env-from-file"
++  source "@out@/bin/opensearch-env-from-file"
+ 
+   # Parse Docker env vars to customize OpenSearch
+   #
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc6040119657..753f72a0cdbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23767,6 +23767,8 @@ with pkgs;
     modules = [];
   };
 
+  opensearch = callPackage ../servers/search/opensearch { };
+
   opensmtpd = callPackage ../servers/mail/opensmtpd { };
   opensmtpd-extras = callPackage ../servers/mail/opensmtpd/extras.nix { };
   opensmtpd-filter-rspamd = callPackage ../servers/mail/opensmtpd/filter-rspamd.nix { };
