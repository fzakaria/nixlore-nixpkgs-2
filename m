From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: add 10ms delay to send_key
Date: Sat, 04 Dec 2021 02:47:05 +0000
Message-ID: <148545.patch.58c73dc0ae48@nixpkgs.nixlore.dev>
In-Reply-To: <148545@nixpkgs.nixlore.dev>
References: <148545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148545/commits/58c73dc0ae486fcda1277745f5f7314881502b18
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attempt to fix https://github.com/NixOS/nixpkgs/issues/147294

(cherry picked from commit 60422ba2ead07583dba311e9597f07789fe061d6)
---
 nixos/lib/test-driver/test-driver.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 643446f313e3..adacca47abe6 100755
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -904,6 +904,7 @@ class Machine:
     def send_key(self, key: str) -> None:
         key = CHAR_TO_KEY.get(key, key)
         self.send_monitor_command("sendkey {}".format(key))
+        time.sleep(0.01)
 
     def start(self) -> None:
         if self.booted:
