From: "Yuchen Guo" <yguo@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libcanlock: init at 3.3.0; inn: init at 2.7.1
Date: Thu, 10 Aug 2023 09:22:17 +0000
Message-ID: <248320.patch.fdb7901dbe7d@nixpkgs.nixlore.dev>
In-Reply-To: <248320@nixpkgs.nixlore.dev>
References: <248320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248320/commits/fdb7901dbe7dce65489e92cdc0f49e93f5e2dc62
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libcanlock/default.nix          |  36 +++++++
 pkgs/servers/news/inn/default.nix             | 100 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 140 insertions(+)
 create mode 100644 pkgs/development/libraries/libcanlock/default.nix
 create mode 100644 pkgs/servers/news/inn/default.nix

diff --git a/pkgs/development/libraries/libcanlock/default.nix b/pkgs/development/libraries/libcanlock/default.nix
new file mode 100644
index 000000000000..450bc55239d4
--- /dev/null
+++ b/pkgs/development/libraries/libcanlock/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, bison
+, flex
+, fetchurl
+}:
+
+let
+  version = "3.3.0";
+  pname = "libcanlock";
+
+in stdenv.mkDerivation {
+  inherit version pname;
+
+  src = fetchurl {
+    url =
+      "https://micha.freeshell.org/libcanlock/src/libcanlock-${version}.tar.bz2";
+    hash = "sha256-pwn1nWYRAxwpO0g8+gvmw31saCIMyUruROSp6r92mI0=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  buildInputs = [ ];
+
+  meta = {
+    description =
+      " A standalone RFC 8315 Netnews Cancel-Lock implementation for Unix";
+    homepage = "https://micha.freeshell.org/libcanlock/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.ne9z ];
+  };
+}
diff --git a/pkgs/servers/news/inn/default.nix b/pkgs/servers/news/inn/default.nix
new file mode 100644
index 000000000000..0fd05bea730c
--- /dev/null
+++ b/pkgs/servers/news/inn/default.nix
@@ -0,0 +1,100 @@
+{ lib
+, stdenv
+, fetchurl
+, bison
+, flex
+, perl
+, libcanlock
+, sqlite
+, pkg-config
+, systemd
+, python3
+, gnupg
+, openssl
+, cyrus_sasl
+, krb5
+, perlPackages
+, pam
+, uucp
+, db62
+, wget
+, ncftp
+, sendmailPath ? "/run/wrappers/bin/sendmail"
+, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, zlib
+, withCanlock ? true
+, withKrb5 ? true
+, withOpenSSL ? true
+, withPerl ? true
+, withPython3 ? true
+, withPam ? stdenv.isLinux
+, withBdb ? true
+, withSASL ? true
+, withSQLite3 ? true
+, withZlib ? true
+}:
+
+let
+  pname = "inn";
+  version = "2.7.1";
+
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://downloads.isc.org/isc/inn/inn-${version}.tar.gz";
+    hash = "sha256-6ODKd/YPlQ8XR8gvcml918Jpe8aRtG91YgViVXldk/Q=";
+  };
+
+  configureFlags = [
+    "--with-sendmail=${sendmailPath}"
+    "--enable-largefiles"
+  ] ++ (if withKrb5 then
+    [ "--with-krb5" ]
+  else if withPerl then
+    [ "--with-perl" ]
+  else if withPython3 then
+    [ "--with-python" ]
+  else if withSASL then
+    [ "--with-sasl" ]
+  else
+    [ ]);
+
+  propagatedBuildInputs = builtins.attrValues {
+    inherit (perlPackages) MIMETools GD Encode DBDSQLite;
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+    perl
+    pkg-config
+    python3
+    gnupg
+    cyrus_sasl
+    krb5
+    uucp
+    wget
+    ncftp
+  ]
+  ++ (lib.optional withBdb [ db62 ])
+  ++ (lib.optional withPam [ pam ])
+  ++ (lib.optional withSQLite3 [ sqlite ])
+  ++ (lib.optional withZlib [ zlib ])
+  ++ (lib.optional withCanlock [ libcanlock ])
+  ++ (lib.optional withOpenSSL [ openssl ])
+  ++ (lib.optional withSystemd [ systemd ]);
+
+  preInstall = ''
+    export CHOWNPROG=set CHGRPPROG=set
+  '';
+
+  buildInputs = [ ];
+
+  meta = {
+    homepage = "https://www.eyrie.org/~eagle/software/inn/";
+    description = "INN (InterNetNews) is a full-featured and flexible news server package";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.ne9z ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ba26b924f42..46314f84d8d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22358,6 +22358,8 @@ with pkgs;
 
   libcangjie = callPackage ../development/libraries/libcangjie { };
 
+  libcanlock = callPackage ../development/libraries/libcanlock { };
+
   libcollectdclient = callPackage ../development/libraries/libcollectdclient { };
 
   libcpr = callPackage ../development/libraries/libcpr { };
@@ -26316,6 +26318,8 @@ with pkgs;
     theme-spring = callPackage ../servers/icingaweb2/theme-spring { };
   };
 
+  inn = callPackage ../servers/news/inn { };
+
   inspircd = callPackage ../servers/irc/inspircd { };
 
   inspircdMinimal = inspircd.override { extraModules = []; };
