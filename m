From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: log what to do if backdoor service doesn't come oneline
Date: Sat, 29 Jul 2023 20:01:16 +0000
Message-ID: <246093.patch.84d9a1e808d9@nixpkgs.nixlore.dev>
In-Reply-To: <246093@nixpkgs.nixlore.dev>
References: <246093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246093/commits/84d9a1e808d9a0a10f7485b496b3cbf25430cdaf
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 789dee101f0c..da27e8759050 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -833,6 +833,7 @@ class Machine:
             # TODO: do we want to bail after a set number of attempts?
             while not shell_ready(timeout_secs=30):
                 self.log("Guest root shell did not produce any data yet...")
+                self.log("  To debug, enter the VM and run 'systemctl status backdoor.service'.")
 
             while True:
                 chunk = self.shell.recv(1024)
