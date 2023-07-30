From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: format
Date: Sun, 30 Jul 2023 13:26:31 +0000
Message-ID: <246191.patch.a0c846a05ad7@nixpkgs.nixlore.dev>
In-Reply-To: <246191@nixpkgs.nixlore.dev>
References: <246191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246191/commits/a0c846a05ad76b7f36c6672988175984285f7849
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a `black --check --diff ${src}/test_driver` check in
nixos-test-driver's checkPhase so this format change will be needed.
---
 nixos/lib/test-driver/test_driver/machine.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index da27e8759050..809fd690d717 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -833,7 +833,9 @@ class Machine:
             # TODO: do we want to bail after a set number of attempts?
             while not shell_ready(timeout_secs=30):
                 self.log("Guest root shell did not produce any data yet...")
-                self.log("  To debug, enter the VM and run 'systemctl status backdoor.service'.")
+                self.log(
+                    "  To debug, enter the VM and run 'systemctl status backdoor.service'."
+                )
 
             while True:
                 chunk = self.shell.recv(1024)
