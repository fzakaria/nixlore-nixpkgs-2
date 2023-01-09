From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/evcc: Ignore ERROR level messages
Date: Mon, 09 Jan 2023 01:36:25 +0000
Message-ID: <209797.patch.56103f5f70bd@nixpkgs.nixlore.dev>
In-Reply-To: <209797@nixpkgs.nixlore.dev>
References: <209797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209797/commits/56103f5f70bdc38e459a6f7c033809446b7fd7d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version checker fails with an ERROR message, so asserting on that
isn't useful for us since 0.110.2.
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
