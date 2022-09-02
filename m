From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firebird: refactor
Date: Fri, 02 Sep 2022 18:46:03 +0000
Message-ID: <189495.patch.dd9923c102f2@nixpkgs.nixlore.dev>
In-Reply-To: <189495@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495/commits/dd9923c102f27c42f5fd4e087903dc0ce2de6dab
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/firebird.nix | 37 +++-----
 pkgs/servers/firebird/2_5.nix                 | 74 ++++++++++++++++
 pkgs/servers/firebird/3.nix                   | 62 +++++++++++++
 pkgs/servers/firebird/4.nix                   | 80 +++++++++++++++++
 pkgs/servers/firebird/default.nix             | 86 -------------------
 pkgs/top-level/all-packages.nix               |  6 +-
 6 files changed, 233 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/servers/firebird/2_5.nix
 create mode 100644 pkgs/servers/firebird/3.nix
 create mode 100644 pkgs/servers/firebird/4.nix
 delete mode 100644 pkgs/servers/firebird/default.nix

diff --git a/nixos/modules/services/databases/firebird.nix b/nixos/modules/services/databases/firebird.nix
index b2c4a5dd8f62..331a5c59e7fa 100644
--- a/nixos/modules/services/databases/firebird.nix
+++ b/nixos/modules/services/databases/firebird.nix
@@ -1,6 +1,6 @@
 { config, lib, pkgs, ... }:
 
-# TODO: This may file may need additional review, eg which configuartions to
+# TODO: This may file may need additional review, eg which configurations to
 # expose to the user.
 #
 # I only used it to access some simple databases.
@@ -22,20 +22,14 @@
 with lib;
 
 let
-
   cfg = config.services.firebird;
-
   firebird = cfg.package;
-
   dataDir = "${cfg.baseDir}/data";
   systemDir = "${cfg.baseDir}/system";
-
 in
 
 {
-
   ###### interface
-
   options = {
 
     services.firebird = {
@@ -55,6 +49,7 @@ in
 
       port = mkOption {
         default = 3050;
+        defaultText = "3050";
         type = types.port;
         description = lib.mdDoc ''
           Port Firebird uses.
@@ -101,29 +96,21 @@ in
 
         # TODO: moving security2.fdb into the data directory works, maybe there
         # is a better way
-        preStart =
-          ''
-            if ! test -e "${systemDir}/security2.fdb"; then
-                cp ${firebird}/security2.fdb "${systemDir}"
-            fi
-
-            if ! test -e "${systemDir}/security3.fdb"; then
-                cp ${firebird}/security3.fdb "${systemDir}"
-            fi
-
-            if ! test -e "${systemDir}/security4.fdb"; then
-                cp ${firebird}/security4.fdb "${systemDir}"
-            fi
+        preStart = ''
+          if ! test -e "${systemDir}/security${lib.versions.major firebird.version}.fdb"; then
+              cp ${firebird}/security${lib.versions.major firebird.version}.fdb "${systemDir}"
+          fi
 
-            chmod -R 700         "${dataDir}" "${systemDir}" /var/log/firebird
-          '';
+          chmod -R 700 "${dataDir}" "${systemDir}" /var/log/firebird
+        '';
 
         serviceConfig.User = cfg.user;
         serviceConfig.LogsDirectory = "firebird";
         serviceConfig.LogsDirectoryMode = "0700";
-        serviceConfig.ExecStart = "${firebird}/bin/fbserver -d";
 
-        # TODO think about shutdown
+        serviceConfig.ExecStart = "${firebird}/bin/firebird -d";
+
+        # TODO implement: shutdown, restart, stop
       };
 
     environment.etc."firebird/firebird.msg".source = "${firebird}/firebird.msg";
@@ -147,7 +134,7 @@ in
       # ConnectionTimeout = 180
 
       #RemoteServiceName = gds_db
-      RemoteServicePort = ${cfg.port}
+      RemoteServicePort = ${builtins.toString cfg.port}
 
       # randomly choose port for server Event Notification
       #RemoteAuxPort = 0
diff --git a/pkgs/servers/firebird/2_5.nix b/pkgs/servers/firebird/2_5.nix
new file mode 100644
index 000000000000..d037999bc2b0
--- /dev/null
+++ b/pkgs/servers/firebird/2_5.nix
@@ -0,0 +1,74 @@
+{ autoreconfHook
+, fetchFromGitHub
+, firebird
+, lib
+, libedit
+, stdenv
+
+### icu:
+#     You may have trouble sharing database files with windows
+#     users if "Collation unicode" columns are being used.
+#     windows icu version is *30.dll, however neither the icu 3.0 nor the 3.6
+#     sources look close to what ships with this package.
+#     Thus I think its best to trust firebird devs and use their version.
+#
+#     icu version missmatch may cause such error when selecting from a table:
+#       "Collation unicode for character set utf8 is not installed"
+#
+#     icu 3.0 can be built on nix (by dropping the #elif case and make | make)
+, icu ? null
+, superServer ? false
+, port ? 3050
+, serviceName ? "gds_db"
+}:
+
+stdenv.mkDerivation rec {
+  pname = "firebird";
+  version = "2.5.9";
+
+  src = fetchFromGitHub {
+    owner = "FirebirdSQL";
+    repo = "firebird";
+    rev = "R${lib.replaceStrings [ "." ] [ "_" ] version}";
+    sha256 = "sha256-YyvlMeBux80OpVhsCv+6IVxKXFRsgdr+1siupMR13JM=";
+  };
+
+  configureFlags = [
+    "--with-serivec-port=${builtins.toString port}"
+    "--with-service-name=${serviceName}"
+    "--with-fbconf=/etc/firebird"
+    "--with-fblog=/var/log/"
+    "--with-fbglock=/run/firebird"
+    "--with-fbsecure-db=/var/lib/firebird/system"
+    "--with-fbmsg=/etc/firebird/"
+    "--with-system-editline"
+    (lib.optional (icu != null) "--with-system-icu")
+    (lib.optional superServer "--enable-superserver")
+  ];
+
+  # Error: ../gen/firebird/bin/gpre_boot: No such file or directory
+  # enableParallelBuilding = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [
+    icu
+    libedit
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r gen/firebird/* $out
+    ln -s $out/bin/fb${if superServer then "server" else "_smp_server"} $out/bin/firebird
+    runHook postInstall
+  '';
+
+  meta = firebird.meta // {
+    hydraPlatforms = [];
+    platforms = [ "x86_64-linux" ];
+    broken = false; # Firebird 2.5 is working at 2022-09-11
+  };
+}
diff --git a/pkgs/servers/firebird/3.nix b/pkgs/servers/firebird/3.nix
new file mode 100644
index 000000000000..e1f6fd8aa4a1
--- /dev/null
+++ b/pkgs/servers/firebird/3.nix
@@ -0,0 +1,62 @@
+{ autoreconfHook
+, fetchFromGitHub
+, icu
+, lib
+, libedit
+, libtomcrypt
+, libtommath
+, stdenv
+, unzip
+, zlib
+, firebird
+
+, superServer ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "firebird";
+  version = "3.0.10";
+
+  src = fetchFromGitHub {
+    owner = "FirebirdSQL";
+    repo = "firebird";
+    rev = "v${version}";
+    sha256 = "sha256-PT2b3989n/7xLGNREWinEey9SGnAXShITdum+yiFlHY=";
+  };
+
+  configureFlags = [
+    "--with-system-editline"
+  ] ++ lib.optional superServer "--enable-superserver";
+
+  enableParallelBuilding = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    icu
+    libedit
+    libtommath
+    zlib
+  ];
+
+  preBuild = ''
+    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ icu ]}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r gen/Release/firebird/* $out
+    runHook postInstall
+  '';
+
+  meta = firebird.meta // {
+    hydraPlatforms = [];
+    platforms = [ "x86_64-linux" ];
+    broken = true; # 2022-09-11
+  };
+}
diff --git a/pkgs/servers/firebird/4.nix b/pkgs/servers/firebird/4.nix
new file mode 100644
index 000000000000..1dfe804bf47a
--- /dev/null
+++ b/pkgs/servers/firebird/4.nix
@@ -0,0 +1,80 @@
+{ autoreconfHook
+, fetchFromGitHub
+, icu
+, lib
+, libedit
+, libtomcrypt
+, libtommath
+, stdenv
+, unzip
+, zlib
+
+, superServer ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "firebird";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "FirebirdSQL";
+    repo = "firebird";
+    rev = "v${version}";
+    sha256 = "sha256-hddW/cozboGw693q4k5f4+x9ccQFWFytXPUaBVkFnL4=";
+  };
+
+  configureFlags = [
+    "--with-system-editline"
+  ] ++ lib.optional superServer "--enable-superserver";
+
+  enableParallelBuilding = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    unzip
+  ];
+
+  buildInputs = [
+    icu
+    libedit
+    libtomcrypt
+    libtommath
+    zlib
+  ];
+
+  preBuild = ''
+    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ icu ]}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r gen/Release/firebird/* $out
+
+    mkdir -p $client/lib/
+    cp -r gen/Release/firebird/lib/libfbclient.so* $client/lib/
+
+    runHook postInstall
+  '';
+
+  outputs = [ "out" "client" ];
+
+  meta = with lib; {
+    description = "SQL relational database management system";
+    changelog = "https://github.com/FirebirdSQL/firebird/blob/v${version}/CHANGELOG.md";
+    downloadPage = "https://github.com/FirebirdSQL/firebird/";
+    homepage = "https://firebirdsql.org/";
+    license = [
+      "IDPL-1.0" # https://www.firebirdsql.org/en/initial-developer-s-public-license-version-1-0/
+      "Interbase-1.0" # https://www.firebirdsql.org/en/interbase-public-license/
+    ];
+    maintainers = with maintainers; [ marcweber superherointj ];
+    platforms = platforms.linux;
+    # broken = true; # 2022-09-11:
+                     # Firebird server is not properly packaged, and is broken.
+                     # Firebird client lib is fine and is required downstream, blocking from enabling broken.
+  };
+}
diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
deleted file mode 100644
index 3f98beede3ab..000000000000
--- a/pkgs/servers/firebird/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, libedit, autoreconfHook, zlib, unzip, libtommath, libtomcrypt, icu, superServer ? false }:
-
-let base = {
-  pname = "firebird";
-
-  meta = with lib; {
-    description = "SQL relational database management system";
-    downloadPage = "https://github.com/FirebirdSQL/firebird/";
-    homepage = "https://firebirdsql.org/";
-    changelog = "https://github.com/FirebirdSQL/firebird/blob/master/CHANGELOG.md";
-    license = [ "IDPL" "Interbase-1.0" ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ marcweber superherointj ];
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  buildInputs = [ libedit icu ];
-
-  LD_LIBRARY_PATH = lib.makeLibraryPath [ icu ];
-
-  configureFlags = [
-    "--with-system-editline"
-  ] ++ (lib.optional superServer "--enable-superserver");
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cp -r gen/Release/firebird/* $out
-    runHook postInstall
-  '';
-
-}; in rec {
-
-  firebird_2_5 = stdenv.mkDerivation (base // rec {
-    version = "2.5.9";
-
-    src = fetchFromGitHub {
-      owner = "FirebirdSQL";
-      repo = "firebird";
-      rev = "R${builtins.replaceStrings [ "." ] [ "_" ] version}";
-      sha256 = "sha256-YyvlMeBux80OpVhsCv+6IVxKXFRsgdr+1siupMR13JM=";
-    };
-
-    configureFlags = base.configureFlags ++ [ "--with-system-icu" ];
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r gen/firebird/* $out
-      runHook postInstall
-    '';
-
-    meta = base.meta // { platforms = [ "x86_64-linux" ]; };
-  });
-
-  firebird_3 = stdenv.mkDerivation (base // rec {
-    version = "3.0.10";
-
-    src = fetchFromGitHub {
-      owner = "FirebirdSQL";
-      repo = "firebird";
-      rev = "v${version}";
-      sha256 = "sha256-PT2b3989n/7xLGNREWinEey9SGnAXShITdum+yiFlHY=";
-    };
-
-    buildInputs = base.buildInputs ++ [ zlib libtommath ];
-
-    meta = base.meta // { platforms = [ "x86_64-linux" ]; };
-  });
-
-  firebird_4 = stdenv.mkDerivation (base // rec {
-    version = "4.0.2";
-
-    src = fetchFromGitHub {
-      owner = "FirebirdSQL";
-      repo = "firebird";
-      rev = "v${version}";
-      sha256 = "sha256-hddW/cozboGw693q4k5f4+x9ccQFWFytXPUaBVkFnL4=";
-    };
-
-    buildInputs = base.buildInputs ++ [ zlib unzip libtommath libtomcrypt ];
-  });
-
-  firebird = firebird_4;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c85ae5413403..747b5c92e4ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22660,7 +22660,11 @@ with pkgs;
 
   felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
 
-  inherit (callPackages ../servers/firebird { }) firebird_4 firebird_3 firebird_2_5 firebird;
+  firebird_2_5 = callPackage ../servers/firebird/2_5.nix { };
+  firebird_3 = callPackage ../servers/firebird/3.nix { };
+  firebird_4 = callPackage ../servers/firebird/4.nix { };
+  firebird = firebird_4;
+  firebird-client-lib = firebird.client;
 
   freeradius = callPackage ../servers/freeradius { };
 
