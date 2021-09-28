From: "Matthew Kenigsberg" <matthewkenigsberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Remove unused keep_vm_state instance variable
Date: Tue, 28 Sep 2021 17:12:33 +0000
Message-ID: <139788.patch.1634d72d16b3@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788/commits/1634d72d16b3a2175f80e47bf2425a92773bb6f1
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index c2651467f147..bf2635807d7d 100755
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -401,7 +401,6 @@ class Machine:
     shell_path: pathlib.Path
 
     start_command: StartCommand
-    keep_vm_state: bool
 
     process: Optional[subprocess.Popen]
     pid: Optional[int]
@@ -426,7 +425,6 @@ class Machine:
         keep_vm_state: bool = False,
     ) -> None:
         self.tmp_dir = tmp_dir
-        self.keep_vm_state = keep_vm_state
         self.name = name
         self.start_command = start_command
 
@@ -437,7 +435,7 @@ class Machine:
         self.state_dir = self.tmp_dir / f"vm-state-{self.name}"
         self.monitor_path = self.state_dir / "monitor"
         self.shell_path = self.state_dir / "shell"
-        if (not self.keep_vm_state) and self.state_dir.exists():
+        if (not keep_vm_state) and self.state_dir.exists():
             self.cleanup_statedir()
         self.state_dir.mkdir(mode=0o700, exist_ok=True)
 
