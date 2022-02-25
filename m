From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.switchTest: workaround after logrotate changes
Date: Fri, 25 Feb 2022 17:07:30 +0000
Message-ID: <161859.patch.51686b587312@nixpkgs.nixlore.dev>
In-Reply-To: <161859@nixpkgs.nixlore.dev>
References: <161859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161859/commits/51686b587312375015b4772559fffdb3712f65de
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 4f297b6521d1..92418466efe7 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -528,7 +528,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         assert_lacks(out, "reloading the following units:")
         assert_contains(out, "\nrestarting the following units: test.service\n")
         assert_lacks(out, "\nstarting the following units:")
-        assert_lacks(out, "the following new units were started:")
         assert_lacks(out, "as well:")
 
         # Rename it
