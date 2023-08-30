From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: add /etc/services override test
Date: Wed, 30 Aug 2023 09:10:37 +0000
Message-ID: <252308.patch.18368f58c153@nixpkgs.nixlore.dev>
In-Reply-To: <252308@nixpkgs.nixlore.dev>
References: <252308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252308/commits/18368f58c1531350089363c09e99c5cbdcb2ba9d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 9 +++++++++
 nixos/tests/networking.nix                 | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index eb1c7512d9200..ace5c356d65b8 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1385,6 +1385,15 @@ in
           val = tempaddrValues.${opt}.sysctl;
          in nameValuePair "net.ipv6.conf.${replaceStrings ["."] ["/"] i.name}.use_tempaddr" val));
 
+    networking.services = lib.mkIf hasFous (lib.attrsets.mapAttrs'
+      (name: { port, ... }: {
+        name = "foo-over-udp-${name}";
+        value = {
+          inherit port;
+          protocols = [ "udp" ];
+        };
+      }) cfg.fooOverUDP);
+
     security.wrappers = {
       ping = {
         owner = "root";
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 46fc715d0891d..fdee7c6554e88 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -457,6 +457,10 @@ let
           import json
 
           machine.wait_for_unit("network.target")
+          machine.succeed("grep foo-over-udp-fou1 /etc/services")
+          machine.succeed("grep foo-over-udp-fou2 /etc/services")
+          machine.succeed("grep foo-over-udp-fou3 /etc/services")
+          machine.succeed("grep foo-over-udp-fou4 /etc/services")
           fous = json.loads(machine.succeed("ip -json fou show"))
           assert {"port": 9001, "gue": None, "family": "inet"} in fous, "fou1 exists"
           assert {"port": 9002, "ipproto": 41, "family": "inet"} in fous, "fou2 exists"
