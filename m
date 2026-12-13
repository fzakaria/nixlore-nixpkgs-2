From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/cosmic: poll until the polkit agent is registered
Date: Sun, 13 Dec 2026 15:38:33 +0000
Message-ID: <601899.patch.0ca8ffc3bd44@nixpkgs.nixlore.dev>
In-Reply-To: <601899@nixpkgs.nixlore.dev>
References: <601899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601899/commits/0ca8ffc3bd44a39107abcc7536529dfb7ddf68f4
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cosmic-osd` registers the polkit agent and this could race previously.

This depends on a specific `polkit` error message, which might not be
ideal.

Closes: #597103
---
 nixos/tests/cosmic/test-script.py | 44 ++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/cosmic/test-script.py b/nixos/tests/cosmic/test-script.py
index 07377fa95fac..8ecd213e6807 100644
--- a/nixos/tests/cosmic/test-script.py
+++ b/nixos/tests/cosmic/test-script.py
@@ -114,18 +114,27 @@ def perform_polkit_authentication_test(
         "-c",
         "echo -n 'polkit test was successful'",
     ]
-    logging.info(f"Running: {polkit_test_command}")
-    polkit_test_process = subprocess.Popen(
-        polkit_test_command,
-        stdout=subprocess.PIPE,
-        stderr=subprocess.PIPE,
-        text=True,
-    )
 
+    def start_polkit_test_process() -> subprocess.Popen[str]:
+        logging.info(f"Running: {polkit_test_command}")
+        return subprocess.Popen(
+            polkit_test_command,
+            stdout=subprocess.PIPE,
+            stderr=subprocess.PIPE,
+            text=True,
+        )
+
+    polkit_test_process = start_polkit_test_process()
+    polkit_test_process_stdout, polkit_test_process_stderr = "", ""
     polkit_popup_deadline = time.monotonic() + 60
     pop_up_msg = "the pop-up for polkit password authentication"
     encountered_polkit_authentication_popup = False
     while time.monotonic() < polkit_popup_deadline:
+        if polkit_test_process.poll() is not None:
+            polkit_test_process_stdout, polkit_test_process_stderr = polkit_test_process.communicate()
+            if "No authentication agent found" not in polkit_test_process_stderr:
+                break
+            polkit_test_process = start_polkit_test_process()
         polkit_popup_check_process = subprocess.run(
             [
                 "pgrep",
@@ -172,17 +181,16 @@ def perform_polkit_authentication_test(
     if not encountered_polkit_authentication_popup:
         logging.error(f"Did not notice {pop_up_msg}")
 
-    polkit_test_process_stdout = ""
-    polkit_test_process_stderr = ""
-    try:
-        polkit_test_process_stdout, polkit_test_process_stderr = (
-            polkit_test_process.communicate(timeout=45)
-        )
-    except subprocess.TimeoutExpired:
-        polkit_test_process.kill()
-        polkit_test_process_stdout, polkit_test_process_stderr = (
-            polkit_test_process.communicate()
-        )
+    if polkit_test_process.returncode is None:
+        try:
+            polkit_test_process_stdout, polkit_test_process_stderr = (
+                polkit_test_process.communicate(timeout=45)
+            )
+        except subprocess.TimeoutExpired:
+            polkit_test_process.kill()
+            polkit_test_process_stdout, polkit_test_process_stderr = (
+                polkit_test_process.communicate()
+            )
 
     logging.info(f"polkit stdout: '{polkit_test_process_stdout}'")
     logging.info(f"polkit stderr: '{polkit_test_process_stderr}'")
