From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] nixos/tests/test-driver: make it clear when shell is ready
Date: Wed, 02 Jun 2021 19:54:55 +0000
Message-ID: <125418.patch.54cd7a0a3b9f@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/54cd7a0a3b9f998d805f33e1e9aac0b28fdd659d
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/machine.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index a50313bbc6d2..249cfdff89d8 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -547,6 +547,7 @@ class Machine:
         Should only be used during testing, not in the production test."""
         self.connect()
         assert self.shell
+        self.log("Terminal is ready (there is no prompt):")
         telnet = telnetlib.Telnet()
         telnet.sock = self.shell
         telnet.interact()
