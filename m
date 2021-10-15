From: "Brian Olsen" <brian@maven-group.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] dovecot_pigeonhole: patch and builder for precompiled sieve scripts
Date: Fri, 15 Oct 2021 05:20:55 +0000
Message-ID: <141711.patch.3fc2d7aba712@nixpkgs.nixlore.dev>
In-Reply-To: <141711@nixpkgs.nixlore.dev>
References: <141711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141711/commits/3fc2d7aba71290f08a0b16925ab5c57643da09fd
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dovecot/plugins/pigeonhole/compile.nix    | 38 +++++++++++++++++++
 .../dovecot/plugins/pigeonhole/default.nix    | 12 +++++-
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix

diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix
new file mode 100644
index 000000000000..e2edfcef8b23
--- /dev/null
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix
@@ -0,0 +1,38 @@
+{dovecot_pigeonhole, lib, writeText }:
+{ name, plugins ? [], extensions ? [], globalExtensions ? [], meta ? {}, ... } @ args:
+with lib;
+let
+  config = writeText "buildSieveScripts-${name}-config" ''
+    plugin {
+      ${optionalString (plugins != [])
+        "sieve_plugins = ${concatStringsSep " " (map (e: "sieve_${e}") plugins)}"}
+      ${optionalString (extensions != [])
+        "sieve_extensions = ${concatStringsSep " " extensions}"}
+      ${optionalString (globalExtensions != [])
+        "sieve_global_extensions = ${concatStringsSep " " globalExtensions}"}
+    }
+  '';
+in
+
+dovecot_pigeonhole.stdenv.mkDerivation (args // {
+  inherit name;
+
+  installPhase = ''
+    mkdir -p "$out/sieve/"
+    for k in $(find * -name \*.sieve); do
+      mkdir -p "$out/sieve/$(dirname "$k")"
+      cp -a "$k" "$out/sieve/$k"
+      if [[ ! -L "$k" ]]; then
+        echo "Compiling $k"
+        touch -m --date=@0 "$out/sieve/$k"
+      else
+        echo "Compiling $k -> $(readlink -f "$k")"
+      fi
+      ${dovecot_pigeonhole}/bin/sievec -c "${config}" "$out/sieve/$k"
+    done
+  '' + (args.installPhase or "");
+
+  meta = {
+    platforms = dovecot_pigeonhole.meta.platforms or lib.platforms.all;
+  } // meta;
+})
diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
index a13a7c104197..754e134d51a3 100644
--- a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, dovecot, openssl }:
+{ lib, stdenv, fetchpatch, fetchurl, dovecot, openssl }:
 let
   dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
 in stdenv.mkDerivation rec {
@@ -12,6 +12,16 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ dovecot openssl ];
 
+  patches = [
+    # Fix mtime comparison so that scripts can be precompiled
+    # https://github.com/dovecot/pigeonhole/pull/4
+    (fetchpatch {
+      name = "binary-mtime.patch";
+      url = https://github.com/dovecot/pigeonhole/commit/3defbec146e195edad336a2c218f108462b0abd7.patch;
+      sha256 = "09mvdw8gjzq9s2l759dz4aj9man8q1akvllsq2j1xa2qmwjfxarp";
+    })
+  ];
+
   preConfigure = ''
     substituteInPlace src/managesieve/managesieve-settings.c --replace \
       ".executable = \"managesieve\"" \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfcfa9450a57..3eede79b3bb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20283,6 +20283,7 @@ with pkgs;
   dovecot = callPackage ../servers/mail/dovecot { };
   dovecot_pigeonhole = callPackage ../servers/mail/dovecot/plugins/pigeonhole { };
   dovecot_fts_xapian = callPackage ../servers/mail/dovecot/plugins/fts_xapian { };
+  buildSieveScripts = callPackage ../servers/mail/dovecot/plugins/pigeonhole/compile.nix { };
 
   dspam = callPackage ../servers/mail/dspam { };
 
