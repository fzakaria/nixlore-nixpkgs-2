From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] formats: add knotConf, including test
Date: Thu, 03 Jun 2021 18:06:58 +0000
Message-ID: <125543.patch.4b77f438c4c3@nixpkgs.nixlore.dev>
In-Reply-To: <125543@nixpkgs.nixlore.dev>
References: <125543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125543/commits/4b77f438c4c3ced3f307d69328b8dd28bfc40439
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: elseym <elseym@me.com>
---
 pkgs/pkgs-lib/formats.nix       | 73 +++++++++++++++++++++++++++++++++
 pkgs/pkgs-lib/tests/formats.nix | 26 ++++++++++++
 2 files changed, 99 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 4b6982f387d0..757d2e71bb0e 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -128,4 +128,77 @@ rec {
     '';
 
   };
+
+  /*
+  Knot uses a configuration format that looks like YAML and quacks
+  like YAML but isn't YAML. In particular:
+
+    - The top level has to be formatted in YAML style, so we can't just
+      throw JSON in
+
+    - Keys may be duplicated, in which case the resulting value is a
+      list composed of all the values set (which we use here)
+
+    - The parser cares a great deal about the order of keys: for
+      instance, when defining an ACL, the `id` attribute must be the
+      first. Unfortunately, this is not documented, nor is the error
+      message thrown if these conditions aren't fulfilled very
+      helpful.
+
+   … so we have an extra format just for knot.
+
+  */
+  knotConf = { knot ? pkgs.knot-dns }: rec {
+    /*
+    The type isn't as strict as it could be: we're trying to strike a
+    balance here between how much code we have to write (and keep
+    synced with knot's behaviour) and how much checking we can do at
+    evaluation time. Either way, knot checks it for complete validity
+    at build time (see the definition of generate).
+
+    Top-level objects ("sections") can be either a "settings block"
+    (an attrset containing some named options) — like "server" and
+    "database" — or a list of settings blocks, like "acl" and "zone".
+    We'll just validate that we have settings blocks, but not if the
+    names or contents correspond to the blocks known by knot.
+    */
+    type = with lib.types; let
+      jsonType = (json {}).type;
+      settingsBlock = (attrsOf jsonType) // { description = "knot.conf(5) settings block"; };
+    in (attrsOf (either settingsBlock (listOf settingsBlock))) // {
+      description = "knot.conf(5)";
+    };
+
+    generateString = settings: with lib; let
+      order = [ "domain" "id" "target" ];
+      attrNamesOrdered = s: intersectLists (attrNames s) order ++ subtractLists order (attrNames s);
+      mkSection = n: v:
+        "${n}:" + (
+          # Empty section
+          if v == [] || v == {} then "\n"
+          # One settings block
+          else if isAttrs v then "\n  " + mkPairs v
+          # Multiple settings blocks
+          else if isList v then concatMapStrings (settingsBlock: "\n- " + mkPairs settingsBlock) v
+          # No settings blocks!?
+          else throw "${generators.toPretty {} v} does not appear to be a valid knot.conf section."
+        );
+      mkPairs = v: concatStringsSep "\n  " (flatten (map (e: mkPair e v.${e}) (attrNamesOrdered v)));
+      mkPair = n: v:
+        if isList v then map (mkPair n) v
+        else singleton ("${n}: " + (
+          if isBool v then boolToString v
+          else if strings.isCoercibleToString v then (builtins.toJSON (toString v))
+          else throw "unsupported value type ${n}=" + (generators.toPretty {} v)
+        ));
+    in concatStringsSep "\n" (mapAttrsToList mkSection settings);
+
+    generate = name: value: pkgs.runCommandNoCC name {
+      nativeBuildInputs = [ knot ];
+      value = generateString value;
+      passAsFile = [ "value" ];
+    } ''
+      knotc --config "$valuePath" conf-export >$out
+    '';
+  };
 }
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 2c117e29e9ba..5c0ed3d13946 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -168,4 +168,30 @@ in runBuildTests {
       level4 = "deep"
     '';
   };
+
+  testKnotConf = {
+    drv = evalFormat formats.knotConf {} {
+      server.listen = [ "0.0.0.0@53" "::@53" ];
+      acl = [
+        { id = "transfer_to_replicas"; address = ["23.23.23.23"]; action = "transfer"; }
+        { id = "update_dyndns"; address = ["fd23::42"]; action = "update"; }
+      ];
+    };
+    expected = ''
+      # Configuration export (Knot DNS ${pkgs.knot-dns.version})
+
+      server:
+          listen: [ "0.0.0.0@53", "::@53" ]
+
+      acl:
+        - id: "transfer_to_replicas"
+          address: "23.23.23.23"
+          action: "transfer"
+
+        - id: "update_dyndns"
+          address: "fd23::42"
+          action: "update"
+
+    '';
+  };
 }
