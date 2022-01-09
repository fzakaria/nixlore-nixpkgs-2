From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] move escapeSystemdExecArg to systemd.nix, more test rewrite
Date: Sun, 09 Jan 2022 15:35:12 +0000
Message-ID: <154154.patch.890177bc711c@nixpkgs.nixlore.dev>
In-Reply-To: <154154@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154/commits/890177bc711cf5cc5c88c5949a231550fec787fd
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/utils.nix                   | 17 -----------------
 nixos/modules/system/boot/systemd.nix |  2 +-
 nixos/tests/all-tests.nix             |  2 +-
 nixos/tests/systemd-commands.nix      |  6 +++---
 4 files changed, 5 insertions(+), 22 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index a97db3633469..ea2934e41750 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -45,23 +45,6 @@ rec {
    replaceChars ["/" "-" " "] ["-" "\\x2d" "\\x20"]
    (removePrefix "/" s);
 
-  # Quotes an argument for use in Exec* service lines.
-  # systemd accepts "-quoted strings with escape sequences, toJSON produces
-  # a subset of these.
-  # Additionally we escape % to disallow expansion of % specifiers. Any lone ;
-  # in the input will be turned it ";" and thus lose its special meaning.
-  # Every $ is escaped to $$, this makes it unnecessary to disable environment
-  # substitution for the directive.
-  escapeSystemdExecArg = arg:
-    let
-      s = builtins.toJSON (if builtins.isPath arg then "${arg}" else toString arg);
-    in
-      replaceChars [ "%" "$" ] [ "%%" "$$" ] s;
-
-  # Quotes a list of arguments into a single string for use in a Exec*
-  # line.
-  escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
-
   # Returns a system path for a given shell package
   toShellPath = shell:
     if types.shellPackage.check shell then
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 60ff46dff95b..95db2dbc6a92 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -274,7 +274,7 @@ let
         else if arg ? substitute
           then arg.substitute
         else
-          escapeSystemdExecArg arg;
+          replaceChars [ "%" "$" ] [ "%%" "$$" ] (builtins.toJSON arg);
       maybeArgv0 = optionalString (argv0 != null) (format argv0);
     in
       "${prefixes}${exe} ${maybeArgv0} ${concatMapStringsSep " " format args}";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 01708fe06792..95a9126365f8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -457,9 +457,9 @@ in
   systemd-analyze = handleTest ./systemd-analyze.nix {};
   systemd-binfmt = handleTestOn ["x86_64-linux"] ./systemd-binfmt.nix {};
   systemd-boot = handleTest ./systemd-boot.nix {};
+  systemd-commands = pkgs.callPackage ./systemd-commands.nix {};
   systemd-confinement = handleTest ./systemd-confinement.nix {};
   systemd-cryptenroll = handleTest ./systemd-cryptenroll.nix {};
-  systemd-escaping = handleTest ./systemd-escaping.nix {};
   systemd-journal = handleTest ./systemd-journal.nix {};
   systemd-networkd = handleTest ./systemd-networkd.nix {};
   systemd-networkd-dhcpserver = handleTest ./systemd-networkd-dhcpserver.nix {};
diff --git a/nixos/tests/systemd-commands.nix b/nixos/tests/systemd-commands.nix
index 7bb86b90732c..4b4e8a1de061 100644
--- a/nixos/tests/systemd-commands.nix
+++ b/nixos/tests/systemd-commands.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ runCommand, stdenv, ... }:
 
 let
   args = [ "a%Nything" "lang=\${LANG}" ";" "/bin/sh -c date" { substitute = "%i \${ENV}"; } ];
@@ -16,12 +16,12 @@ let
     };
   };
   eval = import ../lib/eval-config.nix {
-    system = builtins.currentSystem;
+    system = stdenv.hostPlatform.system;
     modules = [ module ];
   };
 in
 
-pkgs.runCommand "systemd-escaping" {
+runCommand "systemd-escaping" {
   expected = ''script  "a%%Nything" "lang=''$''${LANG}" ";" "/bin/sh -c date" %i ''${ENV}'';
 } ''
   grep -qF "$expected" < ${eval.config.system.build.units."echo.service".unit}/echo.service
