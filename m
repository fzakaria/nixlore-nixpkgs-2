From: "Jan Beinke" <git@janbeinke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/snapserver: Add test of connection and buffer size setting
Date: Sun, 07 Feb 2021 22:49:56 +0000
Message-ID: <112344.patch.c4b5a703ab6e@nixpkgs.nixlore.dev>
In-Reply-To: <112344@nixpkgs.nixlore.dev>
References: <112344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112344/commits/c4b5a703ab6e280332e86f1fa09774af3d1a1592
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addition will cover part of the issue, that was fixed in #112295
and @mweinelt asked to improve the tests.
---
 nixos/tests/snapcast.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/snapcast.nix b/nixos/tests/snapcast.nix
index 05d08d76cc05..2fef63625140 100644
--- a/nixos/tests/snapcast.nix
+++ b/nixos/tests/snapcast.nix
@@ -5,6 +5,7 @@ let
   tcpPort = 10005;
   httpPort = 10080;
   tcpStreamPort = 10006;
+  bufferSize = 742;
 in {
   name = "snapcast";
   meta = with pkgs.lib.maintainers; {
@@ -18,6 +19,7 @@ in {
         port = port;
         tcp.port = tcpPort;
         http.port = httpPort;
+        buffer = bufferSize;
         streams = {
           mpd = {
             type = "pipe";
@@ -35,6 +37,9 @@ in {
         };
       };
     };
+    client = {
+      environment.systemPackages = [ pkgs.snapcast ];
+    };
   };
 
   testScript = ''
@@ -61,5 +66,12 @@ in {
         server.succeed(
             "curl --fail http://localhost:${toString httpPort}/jsonrpc -d '{json.dumps(get_rpc_version)}'"
         )
+
+    with subtest("test a connection"):
+        client.execute("systemd-run snapclient -h server -p ${toString port}")
+        server.wait_until_succeeds(
+            "journalctl -o cat -u snapserver.service | grep -q 'Hello from'"
+        )
+        client.wait_until_succeeds("journalctl -o cat -u run-\* | grep -q ${toString bufferSize}")
   '';
 })
