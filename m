From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests/knot: test RFC42-style config
Date: Thu, 03 Jun 2021 18:07:01 +0000
Message-ID: <125543.patch.de5b12a988e7@nixpkgs.nixlore.dev>
In-Reply-To: <125543@nixpkgs.nixlore.dev>
References: <125543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125543/commits/de5b12a988e72fa6d4241f2d1d5c11134ab21acd
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails to validate/reformat the knot config, because the
config relies on a config file from ~outside the sandbox~
defining a key. I worked around the problem of files from outside the
sandbox by removing "include" from the config for validation, but that
blows up as soon as keys that are only defined outside the sandbox are
referenced.
---
 nixos/tests/knot.nix | 78 ++++++++++++++++++++++----------------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index 22279292f77f..57ae0ca0bd3c 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -114,46 +114,46 @@ in {
       services.knot.enable = true;
       services.knot.keyFiles = [ tsigFile ];
       services.knot.extraArgs = [ "-v" ];
-      services.knot.extraConfig = ''
-        server:
-            listen: 0.0.0.0@53
-            listen: ::@53
-
-        acl:
-          - id: notify_from_master
-            address: 192.168.0.1
-            action: notify
-
-        remote:
-          - id: master
-            address: 192.168.0.1@53
-            key: slave_key
-
-        template:
-          - id: default
-            master: master
-            acl: [notify_from_master]
-            # zonefileless setup
-            # https://www.knot-dns.cz/docs/2.8/html/operation.html#example-2
-            zonefile-sync: -1
-            zonefile-load: none
-            journal-content: all
-            # move databases below the state directory, because they need to be writable
-            journal-db: /var/lib/knot/journal
-            kasp-db: /var/lib/knot/kasp
-            timer-db: /var/lib/knot/timer
-
-        zone:
-          - domain: example.com
-            file: example.com.zone
-
-          - domain: sub.example.com
-            file: sub.example.com.zone
+      services.knot.settings = {
+        server.listen = [ "0.0.0.0@53" "::@53" ];
+
+        acl = lib.singleton {
+          id = "notify_from_master";
+          address = "192.168.0.1";
+          action = "notify";
+        };
+
+        remote = lib.singleton {
+          id = "master";
+          address = "192.168.0.1@53";
+          key = "slave_key";
+        };
+
+        template = lib.singleton {
+          id = "default";
+          master = "master";
+          acl = ["notify_from_master"];
+          # zonefileless setup
+          # https://www.knot-dns.cz/docs/2.8/html/operation.html#example-2
+          zonefile-sync = "-1";
+          zonefile-load = "none";
+          journal-content = "all";
+          # move databases below the state directory, because they need to be writable
+          journal-db = "/var/lib/knot/journal";
+          kasp-db = "/var/lib/knot/kasp";
+          timer-db = "/var/lib/knot/timer";
+        };
+
+        zone = [
+          { domain = "example.com"; file = "example.com.zone"; }
+          { domain = "sub.example.com"; file = "sub.example.com.zone"; }
+        ];
 
-        log:
-          - target: syslog
-            any: info
-      '';
+        log = lib.singleton {
+          target = "syslog";
+          any = "info";
+        };
+      };
     };
     client = { lib, nodes, ... }: {
       imports = [ common ];
