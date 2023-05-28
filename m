From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add `timeout` option for `wait_for_console_text`
Date: Sun, 28 May 2023 11:48:07 +0000
Message-ID: <234513.c1566108794@nixpkgs.nixlore.dev>
In-Reply-To: <234513@nixpkgs.nixlore.dev>
References: <234513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234513#issuecomment-1566108794
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one also causes the test driver to fail to build, due to formatting errors:

```
--- /nix/store/yfvs8ifi2jc6vf1prkmp9rrl1x17xhkm-test-driver/test_driver/machine.py      1970-01-01 00:00:01 +0000
+++ /nix/store/yfvs8ifi2jc6vf1prkmp9rrl1x17xhkm-test-driver/test_driver/machine.py      2023-05-28 11:45:43.825459 +0000
@@ -855,31 +855,32 @@
         with self.nested(f"waiting for {regex} to appear on screen"):
             retry(screen_matches)
 
     def wait_for_console_text(self, regex: str, timeout: int | None = None) -> None:
         """
-            Wait for the provided regex to appear on console.
-            For each reads,
-
-            If timeout is None, timeout is infinite.
-
-            `timeout` is in seconds.
+        Wait for the provided regex to appear on console.
+        For each reads,
+
+        If timeout is None, timeout is infinite.
+
+        `timeout` is in seconds.
         """
         # Buffer the console output, this is needed
         # to match multiline regexes.
         console = io.StringIO()
+
         def console_matches() -> bool:
             nonlocal console
             try:
                 # This will return as soon as possible and
                 # sleep 1 second.
                 console.write(self.last_lines.get(block=False))
             except queue.Empty:
                 pass
             console.seek(0)
             matches = re.search(regex, console.read())
-            return (matches is not None)
+            return matches is not None
 
         with self.nested(f"waiting for {regex} to appear on console"):
             if timeout is not None:
                 retry(console_matches, timeout)
             else:
would reformat /nix/store/yfvs8ifi2jc6vf1prkmp9rrl1x17xhkm-test-driver/test_driver/machine.py

Oh no! 💥 💔 💥
1 file would be reformatted, 5 files would be left unchanged.
```
