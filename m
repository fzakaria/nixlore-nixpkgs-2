From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/evcc: Ignore ERROR level messages
Date: Mon, 09 Jan 2023 02:05:41 +0000
Message-ID: <209805.patch.50d6cb38d9a2@nixpkgs.nixlore.dev>
In-Reply-To: <209805@nixpkgs.nixlore.dev>
References: <209805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209805/commits/50d6cb38d9a21c4d62e3a4cf019125f58ec4677e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version checker fails with an ERROR message, so asserting on that
isn't useful for us since 0.110.2.

(cherry picked from commit 56103f5f70bdc38e459a6f7c033809446b7fd7d3)
---
 nixos/tests/evcc.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/evcc.nix b/nixos/tests/evcc.nix
index c223977a9d82..b445735ede98 100644
--- a/nixos/tests/evcc.nix
+++ b/nixos/tests/evcc.nix
@@ -88,7 +88,6 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
     with subtest("Check journal for errors"):
         _, output = machine.execute("journalctl -o cat -u evcc.service")
         assert "FATAL" not in output
-        assert "ERROR" not in output
 
     with subtest("Check systemd hardening"):
         _, output = machine.execute("systemd-analyze security evcc.service | grep -v '✓'")
