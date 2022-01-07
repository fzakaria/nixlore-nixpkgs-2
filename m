From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/test-driver: add Machine.record_audio
Date: Fri, 07 Jan 2022 23:21:26 +0000
Message-ID: <153916.patch.3f5b1aa95c51@nixpkgs.nixlore.dev>
In-Reply-To: <153916@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916/commits/3f5b1aa95c51defc21b9767dc387f94352d569df
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 82 +++++++++++++++++++-
 nixos/modules/virtualisation/qemu-vm.nix     | 15 ++++
 2 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index a41c419ebe6a..965100507cc2 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -1,7 +1,7 @@
-from contextlib import _GeneratorContextManager
+from contextlib import _GeneratorContextManager, contextmanager
 from pathlib import Path
 from queue import Queue
-from typing import Any, Callable, Dict, Iterable, List, Optional, Tuple
+from typing import Any, Callable, Dict, Iterable, List, Optional, Tuple, Iterator
 import base64
 import io
 import os
@@ -131,6 +131,13 @@ def retry(fn: Callable, timeout: int = 900) -> None:
         raise Exception(f"action timed out after {timeout} seconds")
 
 
+def add_extension_if_simple_name(filename: str, extension: str) -> str:
+    word_pattern = re.compile(r"^[\w\-]+$")
+    if word_pattern.match(filename):
+        filename = f"{filename}.{extension}"
+    return filename
+
+
 class StartCommand:
     """The Base Start Command knows how to append the necesary
     runtime qemu options as determined by a particular test driver
@@ -720,6 +727,77 @@ class Machine:
             if ret.returncode != 0:
                 raise Exception("Cannot convert screenshot")
 
+    @contextmanager
+    def record_audio(
+        self,
+        filename: str,
+        allow_silence: bool = False,
+        device: str = "audio_device",
+        sample_rate: int = 44100,
+        bit_depth: int = 16,
+        channels: int = 2,
+    ) -> Iterator[None]:
+        filename = add_extension_if_simple_name(filename, "wav")
+        out_path = self.out_dir / filename
+
+        info_capture_regex = re.compile(
+            r"^\[(\d+)\]: Capturing audio\(\d+,\d+,\d+\) to (.*): (\d+) bytes$",
+        )
+
+        def capture_info() -> Optional[Tuple[int, int]]:
+            output = self.send_monitor_command("info capture")
+            lines = output.split("\r\n")
+            for line in lines:
+                match = info_capture_regex.match(line)
+                if match is None:
+                    continue
+                if match[2] != str(out_path):
+                    continue
+                idx = int(match[1])
+                n_bytes = int(match[3])
+                return idx, n_bytes
+            return None
+
+        if capture_info() is not None:
+            raise Exception("Capture already running...?")
+
+        res = self.send_monitor_command(
+            f"wavcapture {out_path} {device} {sample_rate} {bit_depth} {channels}"
+        )
+
+        if f"Audiodev '{device}' not found" in res:
+            msg = f"Audio device {repr(device)} not found"
+            if device == "audio_device":
+                msg += " (is virtualisation.audio = true set?)"
+            raise Exception(msg)
+
+        r = capture_info()
+        if r is None:
+            raise Exception("Could not start capture...", res)
+
+        assert r is not None
+        capture_idx: int = r[0]
+
+        yield
+
+        r = capture_info()
+        if r is None:
+            raise Exception(
+                f"Recording {capture_idx} ({out_path}) stopped prematurely?"
+            )
+
+        assert r is not None
+        n_bytes = r[1]
+        if n_bytes == 0 and not allow_silence:
+            raise Exception("No audio recorded!")
+
+        self.send_monitor_command(f"stopcapture {capture_idx}")
+
+        if capture_info() is not None:
+            raise Exception(
+                f"Recording {capture_idx} ({out_path}) could not be stopped"
+            )
+
     def copy_from_host_via_shell(self, source: str, target: str) -> None:
         """Copy a file from the host into the guest by piping it over the
         shell into the destination file. Works without host-guest shared folder.
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 29e3aa024dfa..ddfae86676b7 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -382,6 +382,17 @@ in
           '';
       };
 
+    virtualisation.audio =
+      mkOption {
+        type = types.bool;
+        default = false;
+        description =
+          ''
+            Whether to add an audio device to QEMU. This is just visible to
+            the guest, and not passed through to the host.
+          '';
+      };
+
     virtualisation.cores =
       mkOption {
         type = types.ints.positive;
@@ -857,6 +868,10 @@ in
       (mkIf (!cfg.graphics) [
         "-nographic"
       ])
+      # TODO: ALSA driver might be preferred, but it's laggy as can be. Investigate?
+      (mkIf (cfg.audio) [
+        "-soundhw hda -audiodev id=audio_device,driver=pa"
+      ])
     ];
 
     virtualisation.qemu.drives = mkMerge [
