From: "Justin Wood" <me@ankhers.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Wed, 29 Dec 2021 21:28:59 +0000
Message-ID: <152626.patch.fa98fa2fbd68@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626/commits/fa98fa2fbd68eab7a2b20a99bc947a10d408b959
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/databases/cockroachdb.nix        | 125 +++++++++---------
 pkgs/servers/sql/cockroachdb/default.nix      |  85 +++---------
 pkgs/servers/sql/cockroachdb/generic.nix      |  66 +++++++++
 pkgs/servers/sql/cockroachdb/redacted.patch   |  12 ++
 .../sql/cockroachdb/remove_make_flags.patch   |  18 +++
 pkgs/top-level/all-packages.nix               |   5 +-
 6 files changed, 182 insertions(+), 129 deletions(-)
 create mode 100644 pkgs/servers/sql/cockroachdb/generic.nix
 create mode 100644 pkgs/servers/sql/cockroachdb/redacted.patch
 create mode 100644 pkgs/servers/sql/cockroachdb/remove_make_flags.patch

diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
index eb061af92621..c27f66cc5160 100644
--- a/nixos/modules/services/databases/cockroachdb.nix
+++ b/nixos/modules/services/databases/cockroachdb.nix
@@ -6,49 +6,47 @@ let
   cfg = config.services.cockroachdb;
   crdb = cfg.package;
 
-  escape    = builtins.replaceStrings ["%"] ["%%"];
+  escape = builtins.replaceStrings [ "%" ] [ "%%" ];
   ifNotNull = v: s: optionalString (v != null) s;
 
-  startupCommand = lib.concatStringsSep " "
-    [ # Basic startup
-      "${crdb}/bin/cockroach start"
-      "--logtostderr"
-      "--store=/var/lib/cockroachdb"
-      (ifNotNull cfg.locality "--locality='${cfg.locality}'")
+  startupCommand = lib.concatStringsSep " " [ # Basic startup
+    "${crdb}/bin/cockroach start"
+    "--logtostderr"
+    "--store=/var/lib/cockroachdb"
+    (ifNotNull cfg.locality "--locality='${cfg.locality}'")
 
-      # WebUI settings
-      "--http-addr='${cfg.http.address}:${toString cfg.http.port}'"
+    # WebUI settings
+    "--http-addr='${cfg.http.address}:${toString cfg.http.port}'"
 
-      # Cluster listen address
-      "--listen-addr='${cfg.listen.address}:${toString cfg.listen.port}'"
+    # Cluster listen address
+    "--listen-addr='${cfg.listen.address}:${toString cfg.listen.port}'"
 
-      # Cluster configuration
-      (ifNotNull cfg.join "--join=${cfg.join}")
+    # Cluster configuration
+    "--join=${cfg.join}"
 
-      # Cache and memory settings. Must be escaped.
-      "--cache='${escape cfg.cache}'"
-      "--max-sql-memory='${escape cfg.maxSqlMemory}'"
+    # Cache and memory settings. Must be escaped.
+    "--cache='${escape cfg.cache}'"
+    "--max-sql-memory='${escape cfg.maxSqlMemory}'"
 
-      # Certificate/security settings.
-      (if cfg.insecure then "--insecure" else "--certs-dir=${cfg.certsDir}")
-    ];
+    # Certificate/security settings.
+    (if cfg.insecure then "--insecure" else "--certs-dir=${cfg.certsDir}")
+  ];
 
-    addressOption = descr: defaultPort: {
-      address = mkOption {
-        type = types.str;
-        default = "localhost";
-        description = "Address to bind to for ${descr}";
-      };
+  addressOption = descr: defaultPort: {
+    address = mkOption {
+      type = types.str;
+      default = "localhost";
+      description = "Address to bind to for ${descr}";
+    };
 
-      port = mkOption {
-        type = types.port;
-        default = defaultPort;
-        description = "Port to bind to for ${descr}";
-      };
+    port = mkOption {
+      type = types.port;
+      default = defaultPort;
+      description = "Port to bind to for ${descr}";
     };
-in
+  };
 
-{
+in {
   options = {
     services.cockroachdb = {
       enable = mkEnableOption "CockroachDB Server";
@@ -80,8 +78,8 @@ in
       };
 
       join = mkOption {
-        type = types.nullOr types.str;
-        default = null;
+        type = types.str;
+        default = "localhost";
         description = "The addresses for connecting the node to a cluster.";
       };
 
@@ -112,7 +110,8 @@ in
       openPorts = mkOption {
         type = types.bool;
         default = false;
-        description = "Open firewall ports for cluster communication by default";
+        description =
+          "Open firewall ports for cluster communication by default";
       };
 
       cache = mkOption {
@@ -163,19 +162,19 @@ in
   };
 
   config = mkIf config.services.cockroachdb.enable {
-    assertions = [
-      { assertion = !cfg.insecure -> cfg.certsDir != null;
-        message = "CockroachDB must have a set of SSL certificates (.certsDir), or run in Insecure Mode (.insecure = true)";
-      }
-    ];
+    assertions = [{
+      assertion = !cfg.insecure -> cfg.certsDir != null;
+      message =
+        "CockroachDB must have a set of SSL certificates (.certsDir), or run in Insecure Mode (.insecure = true)";
+    }];
 
     environment.systemPackages = [ crdb ];
 
     users.users = optionalAttrs (cfg.user == "cockroachdb") {
       cockroachdb = {
         description = "CockroachDB Server User";
-        uid         = config.ids.uids.cockroachdb;
-        group       = cfg.group;
+        uid = config.ids.uids.cockroachdb;
+        group = cfg.group;
       };
     };
 
@@ -183,34 +182,34 @@ in
       cockroachdb.gid = config.ids.gids.cockroachdb;
     };
 
-    networking.firewall.allowedTCPPorts = lib.optionals cfg.openPorts
-      [ cfg.http.port cfg.listen.port ];
+    networking.firewall.allowedTCPPorts =
+      lib.optionals cfg.openPorts [ cfg.http.port cfg.listen.port ];
 
-    systemd.services.cockroachdb =
-      { description   = "CockroachDB Server";
-        documentation = [ "man:cockroach(1)" "https://www.cockroachlabs.com" ];
+    systemd.services.cockroachdb = {
+      description = "CockroachDB Server";
+      documentation = [ "man:cockroach(1)" "https://www.cockroachlabs.com" ];
 
-        after    = [ "network.target" "time-sync.target" ];
-        requires = [ "time-sync.target" ];
-        wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" "time-sync.target" ];
+      requires = [ "time-sync.target" ];
+      wantedBy = [ "multi-user.target" ];
 
-        unitConfig.RequiresMountsFor = "/var/lib/cockroachdb";
+      unitConfig.RequiresMountsFor = "/var/lib/cockroachdb";
 
-        serviceConfig =
-          { ExecStart = startupCommand;
-            Type = "notify";
-            User = cfg.user;
-            StateDirectory = "cockroachdb";
-            StateDirectoryMode = "0700";
+      serviceConfig = {
+        ExecStart = startupCommand;
+        Type = "notify";
+        User = cfg.user;
+        StateDirectory = "cockroachdb";
+        StateDirectoryMode = "0700";
 
-            Restart = "always";
+        Restart = "always";
 
-            # A conservative-ish timeout is alright here, because for Type=notify
-            # cockroach will send systemd pings during startup to keep it alive
-            TimeoutStopSec = 60;
-            RestartSec = 10;
-          };
+        # A conservative-ish timeout is alright here, because for Type=notify
+        # cockroach will send systemd pings during startup to keep it alive
+        TimeoutStopSec = 60;
+        RestartSec = 10;
       };
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ thoughtpolice ];
diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index 2026ad05f3ff..21203b8a75a1 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -1,70 +1,25 @@
-{ lib, stdenv, buildGoPackage, fetchurl
-, cmake, xz, which, autoconf
-, ncurses6, libedit, libunwind
-, installShellFiles
-, removeReferencesTo, go
-}:
-
-let
-  darwinDeps = [ libunwind libedit ];
-  linuxDeps  = [ ncurses6 ];
-
-  buildInputs = if stdenv.isDarwin then darwinDeps else linuxDeps;
-  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
-
-in
-buildGoPackage rec {
-  pname = "cockroach";
-  version = "20.1.8";
-
-  goPackagePath = "github.com/cockroachdb/cockroach";
-
-  src = fetchurl {
-    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
-    sha256 = "0mm3hfr778c7djza8gr1clwa8wca4d3ldh9hlg80avw4x664y5zi";
+# https://www.cockroachlabs.com/docs/releases/release-support-policy.html
+
+{ callPackage }: {
+  # Maintenance Support Ends: 2021-11-10
+  # EOL: 2022-05-10
+  cockroachdb_20_2 = callPackage ./generic.nix {
+    version = "20.2.18";
+    sha256 = "1m850w1lm8x14yj2b6l3yvma0dbr6l4lislhy7d2yl37pgbg6s60";
   };
 
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
-
-  inherit nativeBuildInputs buildInputs;
-
-  buildPhase = ''
-    runHook preBuild
-    cd $NIX_BUILD_TOP/go/src/${goPackagePath}
-    patchShebangs .
-    make buildoss
-    cd src/${goPackagePath}
-    for asset in man autocomplete; do
-      ./cockroachoss gen $asset
-    done
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D cockroachoss $out/bin/cockroach
-    installShellCompletion cockroach.bash
-
-    mkdir -p $man/share/man
-    cp -r man $man/share/man
-
-    runHook postInstall
-  '';
-
-  outputs = [ "out" "man" ];
-
-  # fails with `GOFLAGS=-trimpath`
-  allowGoReference = true;
-  preFixup = ''
-    find $out -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${go} '{}' +
-  '';
+  # Maintenance Support Ends: 2022-05-18
+  # EOL: 2022-11-18
+  cockroachdb_21_1 = callPackage ./generic.nix {
+    version = "21.1.13";
+    sha256 = "1npqh75w1x2jjmy512jxqlr4caam96lw74gfs8kdq0iaw6hkh3y2";
+  };
 
-  meta = with lib; {
-    homepage    = "https://www.cockroachlabs.com";
-    description = "A scalable, survivable, strongly-consistent SQL database";
-    license     = licenses.bsl11;
-    platforms   = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
-    maintainers = with maintainers; [ rushmorem thoughtpolice ];
+  # Maintenance Support Ends: 2022-11-16
+  # EOL: 2023-05-16
+  cockroachdb_21_2 = callPackage ./generic.nix {
+    version = "21.2.4";
+    sha256 = "1zflfn4fszg6b1g2z3pw16gni6aismm35n3d87vchasb1l5gvryx";
+    patches = [ ./redacted.patch ];
   };
 }
diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
new file mode 100644
index 000000000000..c08e2df7c035
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/generic.nix
@@ -0,0 +1,66 @@
+{ lib, stdenv, buildGoModule, fetchurl, cmake, xz, which, autoconf, ncurses6
+, libedit, libunwind, installShellFiles, removeReferencesTo, go, version, sha256
+, patches ? [ ] }:
+
+buildGoModule rec {
+  pname = "cockroach";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
+    inherit sha256;
+  };
+  vendorSha256 = null;
+
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
+    "-Wno-error=deprecated-copy"
+    "-Wno-error=redundant-move"
+    "-Wno-error=pessimizing-move"
+  ];
+
+  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
+  buildInputs = if stdenv.isDarwin then [ libunwind libedit ] else [ ncurses6 ];
+
+  inherit patches;
+
+  postPatch = ''
+    patchShebangs .
+  '';
+  buildPhase = ''
+    runHook preBuild
+    export HOME=$TMPDIR
+    make buildoss
+    cd src/github.com/cockroachdb/cockroach
+    for asset in man autocomplete; do
+      ./cockroachoss gen $asset
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D cockroachoss $out/bin/cockroach
+    installShellCompletion cockroach.bash
+
+    installManPage man/man1/*
+
+    runHook postInstall
+  '';
+
+  outputs = [ "out" "man" ];
+
+  # fails with `GOFLAGS=-trimpath`
+  allowGoReference = true;
+  preFixup = ''
+    find $out -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${go} '{}' +
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.cockroachlabs.com";
+    description = "A scalable, survivable, strongly-consistent SQL database";
+    license = licenses.bsl11;
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ rushmorem thoughtpolice turion ];
+  };
+}
diff --git a/pkgs/servers/sql/cockroachdb/redacted.patch b/pkgs/servers/sql/cockroachdb/redacted.patch
new file mode 100644
index 000000000000..73154308d8b6
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/redacted.patch
@@ -0,0 +1,12 @@
+diff --git a/src/github.com/cockroachdb/cockroach/Makefile b/src/github.com/cockroachdb/cockroach/Makefile
+index f3f3c0ff..e854fffb 100644
+--- a/src/github.com/cockroachdb/cockroach/Makefile
++++ b/src/github.com/cockroachdb/cockroach/Makefile
+@@ -790,7 +790,6 @@ SWAGGER_TARGETS := \
+ DOCGEN_TARGETS := \
+ 	bin/.docgen_bnfs \
+ 	bin/.docgen_functions \
+-	docs/generated/redact_safe.md \
+ 	bin/.docgen_http \
+ 	bin/.docgen_logformats \
+ 	docs/generated/logsinks.md \
diff --git a/pkgs/servers/sql/cockroachdb/remove_make_flags.patch b/pkgs/servers/sql/cockroachdb/remove_make_flags.patch
new file mode 100644
index 000000000000..036fc1f987f9
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/remove_make_flags.patch
@@ -0,0 +1,18 @@
+diff --git a/src/github.com/cockroachdb/cockroach/Makefile b/src/github.com/cockroachdb/cockroach/Makefile
+index f3f3c0f..4ee109f 100644
+--- a/src/github.com/cockroachdb/cockroach/Makefile
++++ b/src/github.com/cockroachdb/cockroach/Makefile
+@@ -176,13 +176,6 @@ bindir       := $(prefix)/bin
+ # Avoid reusing GOFLAGS as that is overwritten by various release processes.
+ GOMODVENDORFLAGS := -mod=vendor
+ 
+-ifeq "$(findstring -j,$(shell ps -o args= $$PPID))" ""
+-ifdef NCPUS
+-MAKEFLAGS += -j$(NCPUS)
+-$(info Running make with -j$(NCPUS))
+-endif
+-endif
+-
+ help: ## Print help for targets with comments.
+ 	@echo "Usage:"
+ 	@echo "  make [target...] [VAR=foo VAR2=bar...]"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52cdd7cddba5..38354da3ba7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22076,7 +22076,10 @@ with pkgs;
 
   cpustat = callPackage ../os-specific/linux/cpustat { };
 
-  cockroachdb = callPackage ../servers/sql/cockroachdb { };
+  inherit (callPackage ../servers/sql/cockroachdb { })
+    cockroachdb_20_2 cockroachdb_21_1 cockroachdb_21_2;
+
+  cockroachdb = cockroachdb_21_2;
 
   conky = callPackage ../os-specific/linux/conky ({
     lua = lua5_3_compat;
