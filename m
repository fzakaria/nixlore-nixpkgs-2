From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nixos/test-driver: small cleanups
Date: Sun, 09 Jan 2022 17:35:30 +0000
Message-ID: <154168.patch.d74d1d2a5da6@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/d74d1d2a5da673035bf4ab8864ed9c9b113cb6c6
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index f1a148bbbb88..3c0ed512b270 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -54,7 +54,7 @@ assert all(len(c) == 1 for c in CHAR_TO_KEY.keys())
 
 
 def make_command(args: list) -> str:
-    return " ".join(map(shlex.quote, (map(str, args))))
+    return " ".join(shlex.quote(str(a)) for a in args)
 
 
 def _perform_ocr_on_screenshot(
@@ -65,12 +65,12 @@ def _perform_ocr_on_screenshot(
 
     magick_args = (
         "-filter Catrom -density 72 -resample 300 "
-        + "-contrast -normalize -despeckle -type grayscale "
-        + "-sharpen 1 -posterize 3 -negate -gamma 100 "
-        + "-blur 1x65535"
+        "-contrast -normalize -despeckle -type grayscale "
+        "-sharpen 1 -posterize 3 -negate -gamma 100 "
+        "-blur 1x65535"
     )
 
-    tess_args = f"-c debug_file=/dev/null --psm 11"
+    tess_args = "-c debug_file=/dev/null --psm 11"
 
     cmd = f"convert {magick_args} {screenshot_path} tiff:{screenshot_path}.tiff"
     ret = subprocess.run(cmd, shell=True, capture_output=True)
@@ -589,11 +589,10 @@ class Machine:
             self.connected = False
 
     def get_tty_text(self, tty: str) -> str:
-        status, output = self.execute(
+        return self.succeed(
             "fold -w$(stty -F /dev/tty{0} size | "
             "awk '{{print $2}}') /dev/vcs{0}".format(tty)
         )
-        return output
 
     def wait_until_tty_matches(
         self, tty: str, regexp: str, timeout: int = DEFAULT_TIMEOUT
