From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/knot: add extra cpu core to master
Date: Sat, 04 Dec 2021 01:56:19 +0000
Message-ID: <148543.patch.146ddee13b81@nixpkgs.nixlore.dev>
In-Reply-To: <148543@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543/commits/146ddee13b81cd096f0136ebf217947aab114ddc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This verifies that we allow setting affinity in multicore systems.
---
 nixos/tests/knot.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index bd6c875b5d86..203fd03fac26 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -45,6 +45,10 @@ in {
   nodes = {
     master = { lib, ... }: {
       imports = [ common ];
+
+      # trigger sched_setaffinity syscall
+      virtualisation.cores = 2;
+
       networking.interfaces.eth1 = {
         ipv4.addresses = lib.mkForce [
           { address = "192.168.0.1"; prefixLength = 24; }
