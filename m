From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nixosTests.nixos-test-driver: [WIP]
Date: Sun, 09 Jan 2022 17:35:35 +0000
Message-ID: <154168.patch.aab7842d9970@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/aab7842d9970fecde876502bffa84560b6ad6ce1
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-test-driver/low_level.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/nixos-test-driver/low_level.py b/nixos/tests/nixos-test-driver/low_level.py
index f05d08e67736..b2c19213d6aa 100644
--- a/nixos/tests/nixos-test-driver/low_level.py
+++ b/nixos/tests/nixos-test-driver/low_level.py
@@ -18,6 +18,9 @@ with subtest("low-level commands"):
         machine.wait_until_succeeds("true")
         with must_raise("command `false` failed"):
             machine.succeed("false")
+
+        r = machine.succeed("seq 10000").splitlines()
+        assert r == [str(i + 1) for i in range(10000)]
     with subtest("fail"):
         machine.fail("false")
         machine.wait_until_fails("false")
