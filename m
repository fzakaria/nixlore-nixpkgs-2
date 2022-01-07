From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/test-driver: add check that tmp_dir and out_dir are writable directories
Date: Fri, 07 Jan 2022 16:48:15 +0000
Message-ID: <153866.patch.adf08444130a@nixpkgs.nixlore.dev>
In-Reply-To: <153866@nixpkgs.nixlore.dev>
References: <153866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153866/commits/adf08444130acdc028f7f8a4ff2c0a4c8eb4c7ee
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/driver.py  | 13 +++++++++++++
 nixos/lib/test-driver/test_driver/machine.py |  7 ++-----
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 8effdc855723..3c7cb6ebf9ed 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -18,6 +18,7 @@ class Driver:
     vlans: List[VLan]
     machines: List[Machine]
     polling_conditions: List[PollingCondition]
+    out_dir: Path
 
     def __init__(
         self,
@@ -30,8 +31,19 @@ class Driver:
         self.tests = tests
 
         tmp_dir = Path(os.environ.get("TMPDIR", tempfile.gettempdir()))
+        tmp_dir = tmp_dir.resolve()
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
 
+        if out_dir is None:
+            out_dir = Path(".")
+        out_dir = out_dir.resolve()
+        self.out_dir = out_dir
+
+        # Check that these are 1. a directory 2. writable
+        for (p, name) in [(tmp_dir, "tmp_dir"), (out_dir, "out_dir")]:
+            if not (p.is_dir() and os.access(p, os.W_OK)):
+                raise RuntimeError(f"{name} ({p}) is not a writable directory")
+
         with rootlog.nested("start all VLans"):
             self.vlans = [VLan(nr, tmp_dir) for nr in vlans]
 
@@ -160,6 +172,7 @@ class Driver:
             name=name,
             keep_vm_state=args.get("keep_vm_state", False),
             allow_reboot=args.get("allow_reboot", False),
+            out_dir=self.out_dir,
         )
 
     def serial_stdout_on(self) -> None:
diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 5b17cf926b5a..e52d2781afbf 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -328,7 +328,7 @@ class Machine:
         self,
         tmp_dir: Path,
         start_command: StartCommand,
-        out_dir: Optional[Path] = None,
+        out_dir: Path,
         name: str = "machine",
         keep_vm_state: bool = False,
         allow_reboot: bool = False,
@@ -339,11 +339,8 @@ class Machine:
         self.allow_reboot = allow_reboot
         self.name = name
         self.start_command = start_command
-        self.callbacks = callbacks if callbacks is not None else []
-
-        if out_dir is None:
-            out_dir = Path(".").resolve()
         self.out_dir = out_dir
+        self.callbacks = callbacks if callbacks is not None else []
 
         # set up directories
         self.shared_dir = self.tmp_dir / "shared-xchg"
