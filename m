From: "Farid Zakaria" <fmzakari@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refactor: refactor jruby to allow multiple versions
Date: Fri, 07 Aug 2020 16:28:22 +0000
Message-ID: <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
In-Reply-To: <94876@nixpkgs.nixlore.dev>
References: <94876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94876/commits/1846317dc9c054f32584b7fdd0ca9ae611757b49
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many packages within Nix support multiple packages & a versionless
attribute that tracks "latest";

This refactors the JRuby derivation to be similar to that of Ruby
itself.
---
 .../interpreters/jruby/default.nix            | 75 +++++--------------
 .../interpreters/jruby/generic.nix            | 64 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 85 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/development/interpreters/jruby/generic.nix

diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
index e4511da498c7..76b990e5d247 100644
--- a/pkgs/development/interpreters/jruby/default.nix
+++ b/pkgs/development/interpreters/jruby/default.nix
@@ -1,63 +1,26 @@
-{ stdenv, callPackage, fetchurl, makeWrapper, jre }:
+{ callPackage, lib }:
+rec {
 
-let
-# The version number here is whatever is reported by the RUBY_VERSION string
-rubyVersion = callPackage ../ruby/ruby-version.nix {} "2" "5" "7" "";
-jruby = stdenv.mkDerivation rec {
-  pname = "jruby";
+  rubyVersion = import ../ruby/ruby-version.nix { inherit lib; };
 
-  version = "9.2.13.0";
-
-  src = fetchurl {
-    url = "https://s3.amazonaws.com/jruby.org/downloads/${version}/jruby-bin-${version}.tar.gz";
-    sha256 = "0n5glz6xm3skrfihzn3g5awdxpjsqn2k8k46gv449rk2l50w5a3k";
+  generic_jruby =  {version, sha256, rubyVersion}: callPackage ./generic.nix {
+    inherit version;
+    inherit sha256;
+    inherit rubyVersion;
   };
 
-  buildInputs = [ makeWrapper ];
-
-  installPhase = ''
-     mkdir -pv $out/docs
-     mv * $out
-     rm $out/bin/*.{bat,dll,exe,sh}
-     mv $out/COPYING $out/LICENSE* $out/docs
-
-     for i in $out/bin/jruby{,.bash}; do
-       wrapProgram $i \
-         --set JAVA_HOME ${jre}
-     done
-
-     ln -s $out/bin/jruby $out/bin/ruby
-
-     # Bundler tries to create this directory
-     mkdir -pv $out/${passthru.gemPath}
-     mkdir -p $out/nix-support
-     cat > $out/nix-support/setup-hook <<EOF
-       addGemPath() {
-         addToSearchPath GEM_PATH \$1/${passthru.gemPath}
-       }
-
-       addEnvHooks "$hostOffset" addGemPath
-     EOF
-  '';
-
-  passthru = rec {
-    rubyEngine = "jruby";
-    gemPath = "lib/${rubyEngine}/gems/${rubyVersion.libDir}";
-    libPath = "lib/${rubyEngine}/${rubyVersion.libDir}";
+  v9_2_12_0 = generic_jruby {
+    version = "9.2.12.0";
+    sha256 = "013c1q1n525y9ghp369z1jayivm9bw8c1x0g5lz7479hqhj62zrh";
+    rubyVersion = rubyVersion "2" "5" "7" "";
   };
 
-  meta = with stdenv.lib; {
-    description = "Ruby interpreter written in Java";
-    homepage = "http://jruby.org/";
-    license = with licenses; [ cpl10 gpl2 lgpl21 ];
-    platforms = platforms.unix;
-    maintainers = [ maintainers.fzakaria ];
-  };
-};
-in jruby.overrideAttrs (oldAttrs: {
-  passthru = oldAttrs.passthru // {
-    devEnv = callPackage ../ruby/dev.nix {
-      ruby = jruby;
-    };
+  v9_2_13_0 = generic_jruby {
+    version = "9.2.13.0";
+    sha256 = "0n5glz6xm3skrfihzn3g5awdxpjsqn2k8k46gv449rk2l50w5a3k";
+    rubyVersion = rubyVersion "2" "5" "7" "";
   };
-})
+
+  # jruby tracks the latest
+  latest = v9_2_13_0;
+}
diff --git a/pkgs/development/interpreters/jruby/generic.nix b/pkgs/development/interpreters/jruby/generic.nix
new file mode 100644
index 000000000000..7e2a00526946
--- /dev/null
+++ b/pkgs/development/interpreters/jruby/generic.nix
@@ -0,0 +1,64 @@
+{ stdenv,
+  callPackage,
+  fetchurl,
+  makeWrapper,
+  jre,
+  version,
+  sha256,
+  # The version number here is whatever is reported by the RUBY_VERSION string
+  rubyVersion}:
+let self = stdenv.mkDerivation rec {
+  inherit version;
+
+  pname = "jruby";
+
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/jruby.org/downloads/${version}/jruby-bin-${version}.tar.gz";
+    sha256 = sha256;
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  installPhase = ''
+     mkdir -pv $out/docs
+     mv * $out
+     rm $out/bin/*.{bat,dll,exe,sh}
+     mv $out/COPYING $out/LICENSE* $out/docs
+
+     for i in $out/bin/jruby{,.bash}; do
+       wrapProgram $i \
+         --set JAVA_HOME ${jre}
+     done
+
+     ln -s $out/bin/jruby $out/bin/ruby
+
+     # Bundler tries to create this directory
+     mkdir -pv $out/${passthru.gemPath}
+     mkdir -p $out/nix-support
+     cat > $out/nix-support/setup-hook <<EOF
+       addGemPath() {
+         addToSearchPath GEM_PATH \$1/${passthru.gemPath}
+       }
+
+       addEnvHooks "$hostOffset" addGemPath
+     EOF
+  '';
+
+  passthru = rec {
+    rubyEngine = "jruby";
+    gemPath = "lib/${rubyEngine}/gems/${rubyVersion.libDir}";
+    libPath = "lib/${rubyEngine}/${rubyVersion.libDir}";
+    devEnv = callPackage ../ruby/dev.nix {
+      ruby = self;
+    };
+  };
+
+  meta = with stdenv.lib; {
+    description = "Ruby interpreter written in Java";
+    homepage = "http://jruby.org/";
+    license = with licenses; [ cpl10 gpl2 lgpl21 ];
+    platforms = platforms.unix;
+    maintainers = [ maintainers.fzakaria ];
+  };
+};
+in self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abba2623a575..90a7b7f4702c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10084,7 +10084,8 @@ in
 
   sourceFromHead = callPackage ../build-support/source-from-head-fun.nix {};
 
-  jruby = callPackage ../development/interpreters/jruby { };
+  jruby-group = callPackage ../development/interpreters/jruby {};
+  jruby = jruby-group.latest;
 
   jython = callPackage ../development/interpreters/jython {};
 
