From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/sway: skip type check for now
Date: Sat, 04 Jun 2022 04:07:48 +0000
Message-ID: <176182.patch.41cd411c0354@nixpkgs.nixlore.dev>
In-Reply-To: <176182@nixpkgs.nixlore.dev>
References: <176182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176182/commits/41cd411c03541663a59c95b1ecee598ee6d3d90c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sway.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 8f95f2a030d1..52e2c7c99ec4 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -4,6 +4,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     maintainers = with lib.maintainers; [ primeos synthetica ];
   };
 
+  # testScriptWithTypes:49: error: Cannot call function of unknown type
+  #           (machine.succeed if succeed else machine.execute)(
+  #           ^
+  # Found 1 error in 1 file (checked 1 source file)
+  skipTypeCheck = true;
+
   nodes.machine = { config, ... }: {
     # Automatically login on tty1 as a normal user:
     imports = [ ./common/user-account.nix ];
