From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 08:07:58 +0000
Message-ID: <231032.patch.f3a45c611da5@nixpkgs.nixlore.dev>
In-Reply-To: <231032@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032/commits/f3a45c611da52c37770cda3f3b506ecce606d64a
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running two nixos-test-driver instances that use VLANs on the same
machine, the tmpdir used for vde_switch sockets overlap. This leads to
broken virtual networking in at least one of the two sides, usually with
a zombie vde_switch process.

There are other sources of conflicts/race conditions between
nixos-test-driver instances (e.g. vm-state-* directories) but this one
seems like the easiest to hit by far in my testing.

In theory this shouldn't impact runs on Hydra or via nix-build tests/...
since they should be running in a sandbox with their own tmpdir. In
practice, I'm seeing on Hydra very similar symptoms to the failures I've
observed locally when this race condition is hit, and I'm not completely
sure how to explain it just yet.
---
 nixos/lib/test-driver/test_driver/vlan.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/vlan.py b/nixos/lib/test-driver/test_driver/vlan.py
index f2a7f250d1d2..15f1a83be5bb 100644
--- a/nixos/lib/test-driver/test_driver/vlan.py
+++ b/nixos/lib/test-driver/test_driver/vlan.py
@@ -3,6 +3,7 @@ import io
 import os
 import pty
 import subprocess
+import tempfile
 
 from test_driver.logger import rootlog
 
@@ -13,6 +14,7 @@ class VLan:
     """
 
     nr: int
+    socket_tmp: tempfile.TemporaryDirectory
     socket_dir: Path
 
     process: subprocess.Popen
@@ -24,7 +26,10 @@ class VLan:
 
     def __init__(self, nr: int, tmp_dir: Path):
         self.nr = nr
-        self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
+        self.socket_tmp = tempfile.TemporaryDirectory(
+            prefix=f"vde{self.nr}.ctl", dir=tmp_dir
+        )
+        self.socket_dir = Path(self.socket_tmp.name)
 
         # TODO: don't side-effect environment here
         os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)
@@ -60,3 +65,4 @@ class VLan:
         rootlog.info(f"kill vlan (pid {self.pid})")
         self.fd.close()
         self.process.terminate()
+        self.socket_tmp.cleanup()
