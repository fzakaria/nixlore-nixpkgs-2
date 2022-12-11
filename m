From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/evcc: Fail when the unit produces fatal log messages
Date: Sun, 11 Dec 2022 00:51:06 +0000
Message-ID: <205576.patch.f3b538ef2763@nixpkgs.nixlore.dev>
In-Reply-To: <205576@nixpkgs.nixlore.dev>
References: <205576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205576/commits/f3b538ef27635e8ddc786e3b8db8b62d459be971
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76e962151ae9dc0660f343afae782a8b6df3b102)
---
 nixos/tests/evcc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/evcc.nix b/nixos/tests/evcc.nix
index 0fc261142f78..c223977a9d82 100644
--- a/nixos/tests/evcc.nix
+++ b/nixos/tests/evcc.nix
@@ -87,6 +87,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
 
     with subtest("Check journal for errors"):
         _, output = machine.execute("journalctl -o cat -u evcc.service")
+        assert "FATAL" not in output
         assert "ERROR" not in output
 
     with subtest("Check systemd hardening"):
