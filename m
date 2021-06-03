From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] formats.knotConf: support "includes", add debug functionality
Date: Thu, 03 Jun 2021 18:06:59 +0000
Message-ID: <125543.patch.b953a93c8d02@nixpkgs.nixlore.dev>
In-Reply-To: <125543@nixpkgs.nixlore.dev>
References: <125543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125543/commits/b953a93c8d023e1388d8a2bee0354142d54a8e57
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix       | 29 +++++++++++++++++++++++++----
 pkgs/pkgs-lib/tests/formats.nix | 11 ++++++++---
 2 files changed, 33 insertions(+), 7 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 757d2e71bb0e..9e289c5964f1 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -148,7 +148,7 @@ rec {
    … so we have an extra format just for knot.
 
   */
-  knotConf = { knot ? pkgs.knot-dns }: rec {
+  knotConf = { knot ? pkgs.knot-dns, debug ? false }: rec {
     /*
     The type isn't as strict as it could be: we're trying to strike a
     balance here between how much code we have to write (and keep
@@ -156,6 +156,10 @@ rec {
     evaluation time. Either way, knot checks it for complete validity
     at build time (see the definition of generate).
 
+    There is one special top-level object: "includes". This is a list
+    of paths to further config files which will be merged in at
+    runtime by knot. This is useful for secrets.
+
     Top-level objects ("sections") can be either a "settings block"
     (an attrset containing some named options) — like "server" and
     "database" — or a list of settings blocks, like "acl" and "zone".
@@ -165,8 +169,12 @@ rec {
     type = with lib.types; let
       jsonType = (json {}).type;
       settingsBlock = (attrsOf jsonType) // { description = "knot.conf(5) settings block"; };
-    in (attrsOf (either settingsBlock (listOf settingsBlock))) // {
-      description = "knot.conf(5)";
+    in submodule {
+      freeformType = either settingsBlock (listOf settingsBlock);
+      options.include = lib.mkOption {
+        type = listOf path;
+        default = [];
+      };
     };
 
     generateString = settings: with lib; let
@@ -176,6 +184,8 @@ rec {
         "${n}:" + (
           # Empty section
           if v == [] || v == {} then "\n"
+          # Special case: includes
+          else if n == "include" && isList v then " " + builtins.toJSON v
           # One settings block
           else if isAttrs v then "\n  " + mkPairs v
           # Multiple settings blocks
@@ -198,7 +208,18 @@ rec {
       value = generateString value;
       passAsFile = [ "value" ];
     } ''
-      knotc --config "$valuePath" conf-export >$out
+      ${lib.optionalString debug ''cat "$valuePath"; echo''}
+      # Remove includes, since we can't read these paths in the
+      # sandbox while building…
+      grep -v ^include: "$valuePath" > without-includes.conf
+
+      # Format the remaining configuration…
+      knotc --config without-includes.conf conf-export > formatted.conf
+
+      # … and splice the includes back in, while also removing the
+      # comment that contains the knot version string, making this
+      # harder to test.
+      cat <(grep ^include: "$valuePath") <(grep -v "^#" formatted.conf) > $out
     '';
   };
 }
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 5c0ed3d13946..ffc5bd4d9c12 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -170,17 +170,22 @@ in runBuildTests {
   };
 
   testKnotConf = {
-    drv = evalFormat formats.knotConf {} {
-      server.listen = [ "0.0.0.0@53" "::@53" ];
+    drv = evalFormat formats.knotConf { debug = true; } {
+      include = ["/run/secrets/knot-tsig-keys.conf"];
+      server = {
+        identity = "KNOT DNS\nON NIXOS";
+        listen = [ "0.0.0.0@53" "::@53" ];
+      };
       acl = [
         { id = "transfer_to_replicas"; address = ["23.23.23.23"]; action = "transfer"; }
         { id = "update_dyndns"; address = ["fd23::42"]; action = "update"; }
       ];
     };
     expected = ''
-      # Configuration export (Knot DNS ${pkgs.knot-dns.version})
+      include: ["/run/secrets/knot-tsig-keys.conf"]
 
       server:
+          identity: "KNOT DNS\nON NIXOS"
           listen: [ "0.0.0.0@53", "::@53" ]
 
       acl:
