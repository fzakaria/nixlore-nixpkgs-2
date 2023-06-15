From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/test-driver: fix formatting
Date: Thu, 15 Jun 2023 18:52:08 +0000
Message-ID: <237963.patch.1616bfbde76a@nixpkgs.nixlore.dev>
In-Reply-To: <237963@nixpkgs.nixlore.dev>
References: <237963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237963/commits/1616bfbde76a645a12c6ea4208af2f60e39abbfa
X-GitHub-Login: github-actions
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
