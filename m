From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: Verify early stage-1 logging
Date: Fri, 14 May 2021 21:12:51 +0000
Message-ID: <123039.patch.d9ab0c7c622a@nixpkgs.nixlore.dev>
In-Reply-To: <123039@nixpkgs.nixlore.dev>
References: <123039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039/commits/d9ab0c7c622a4ddad91b377b9c05425ecd19ea37
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This verifies:

 - That the very first output is logged
 - That logging to /dev/kmsg works
---
 nixos/tests/boot-stage1.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/boot-stage1.nix b/nixos/tests/boot-stage1.nix
index ce86fc5f494d..099d2b24771b 100644
--- a/nixos/tests/boot-stage1.nix
+++ b/nixos/tests/boot-stage1.nix
@@ -156,6 +156,12 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.fail("kill -0 $(< /run/canary2.pid)")
     machine.succeed('pgrep -a -f "^@canary3$"')
     machine.succeed('pgrep -a -f "^kcanary$"')
+
+    # Checks the boot log includes the earliest output
+    # First and third lines are empty, the second line is the "banner".
+    machine.succeed('head -n2 /run/log/stage-1-init.log | tail -n1 | grep "<<< NixOS Stage 1 >>>"')
+    # Checks the early boot log is in /dev/kmsg
+    machine.succeed('dmesg | grep "<<< NixOS Stage 1 >>>"')
   '';
 
   meta.maintainers = with pkgs.lib.maintainers; [ aszlig ];
