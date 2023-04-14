From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/bird-lg: Add support for traceroute-flags
Date: Fri, 14 Apr 2023 12:55:43 +0000
Message-ID: <226148.patch.55276517bbca@nixpkgs.nixlore.dev>
In-Reply-To: <226148@nixpkgs.nixlore.dev>
References: <226148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226148/commits/55276517bbca47e6d9d0d147f09b1c391bd700d3
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bird-lg.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
index 8ef14c93a2ea..dc861dbfd11b 100644
--- a/nixos/modules/services/networking/bird-lg.nix
+++ b/nixos/modules/services/networking/bird-lg.nix
@@ -33,6 +33,7 @@ let
     "--bird" = px.birdSocket;
     "--listen" = px.listenAddress;
     "--traceroute_bin" = px.traceroute.binary;
+    "--traceroute_flags" = concatStringsSep " " px.traceroute.flags;
     "--traceroute_raw" = px.traceroute.rawOutput;
   };
 
@@ -216,6 +217,12 @@ in
             description = lib.mdDoc "Traceroute's binary path.";
           };
 
+          flags = mkOption {
+            type = with types; listOf str;
+            default = [ ];
+            description = lib.mdDoc "Flags for traceroute process";
+          };
+
           rawOutput = mkOption {
             type = types.bool;
             default = false;
