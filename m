From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.3proxy: fix flakiness
Date: Wed, 09 Sep 2020 03:39:39 +0000
Message-ID: <97500.patch.fabfbffa94b3@nixpkgs.nixlore.dev>
In-Reply-To: <97500@nixpkgs.nixlore.dev>
References: <97500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97500/commits/fabfbffa94b31525bd76c3190792d4db66a5b9a3
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c688868e7a02cb197b9c0b60339400fac904214)
---
 nixos/tests/3proxy.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
index 3e2061d7e42f..de3056f6710f 100644
--- a/nixos/tests/3proxy.nix
+++ b/nixos/tests/3proxy.nix
@@ -134,6 +134,10 @@ import ./make-test-python.nix ({ pkgs, ...} : {
   };
 
   testScript = ''
+    start_all()
+
+    peer0.wait_for_unit("network-online.target")
+
     peer1.wait_for_unit("3proxy.service")
     peer1.wait_for_open_port("9999")
 
