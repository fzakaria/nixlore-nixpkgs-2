From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.lxd: fix test, nftables is now always loaded
Date: Wed, 03 Nov 2021 12:48:17 +0000
Message-ID: <144442.patch.3eaa28d3c408@nixpkgs.nixlore.dev>
In-Reply-To: <144442@nixpkgs.nixlore.dev>
References: <144442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144442/commits/3eaa28d3c408c430f5b54e19ad8197936b18e70e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lxd.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
index 889ca9598e3f..1a3b84a85cf6 100644
--- a/nixos/tests/lxd.nix
+++ b/nixos/tests/lxd.nix
@@ -133,9 +133,5 @@ in {
         )
 
         machine.succeed("lxc delete -f test")
-
-    with subtest("Unless explicitly changed, lxd leans on iptables"):
-        machine.succeed("lsmod | grep ip_tables")
-        machine.fail("lsmod | grep nf_tables")
   '';
 })
