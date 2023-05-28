From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: fix formatting
Date: Sun, 28 May 2023 11:52:01 +0000
Message-ID: <234607.patch.de2a3a418bb5@nixpkgs.nixlore.dev>
In-Reply-To: <234607@nixpkgs.nixlore.dev>
References: <234607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234607/commits/de2a3a418bb59e5ca79350b04947c1c806f07373
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused the test driver to fail to build.

Fixes: 406de94b416 ("nixos/test-driver: add `timeout` option for `wait_for_console_text`")
---
 nixos/lib/test-driver/test_driver/machine.py | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 3673271798a8..1d1d5bef9bf4 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -857,16 +857,17 @@ class Machine:
 
     def wait_for_console_text(self, regex: str, timeout: int | None = None) -> None:
         """
-            Wait for the provided regex to appear on console.
-            For each reads,
+        Wait for the provided regex to appear on console.
+        For each reads,
 
-            If timeout is None, timeout is infinite.
+        If timeout is None, timeout is infinite.
 
-            `timeout` is in seconds.
+        `timeout` is in seconds.
         """
         # Buffer the console output, this is needed
         # to match multiline regexes.
         console = io.StringIO()
+
         def console_matches() -> bool:
             nonlocal console
             try:
@@ -877,7 +878,7 @@ class Machine:
                 pass
             console.seek(0)
             matches = re.search(regex, console.read())
-            return (matches is not None)
+            return matches is not None
 
         with self.nested(f"waiting for {regex} to appear on console"):
             if timeout is not None:
