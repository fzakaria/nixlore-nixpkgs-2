From: "Matthew Kenigsberg" <matthewkenigsberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] (squash) add abstract methods
Date: Tue, 28 Sep 2021 17:12:36 +0000
Message-ID: <139788.patch.56a7d97049b1@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788/commits/56a7d97049b1d14e6bdc3a32779d0f08c2ce2fe7
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index f214bddbf10b..129ea3304534 100755
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -404,6 +404,10 @@ class Machine(ABC):
     ) -> None:
         self.name = name
 
+    @abstractmethod
+    def succeed(self, *commands: str) -> str:
+        pass
+
     @staticmethod
     def create_startcommand(args: Dict[str, str]) -> StartCommand:
         rootlog.warning(
@@ -1009,10 +1013,18 @@ class Machine(ABC):
 class ExecuteMixin(Machine):
     """Contains methods that only need access to execute() in addition to the base Machine interface"""
 
+    @abstractmethod
+    def execute(self, command: str, check_return: bool = True) -> Tuple[int, str]:
+        pass
+
 
 class MonitorMixin(Machine):
     """Contains methods that only need access to send_monitor_command() in addition to the base Machine interface"""
 
+    @abstractmethod
+    def send_monitor_command(self, command: str) -> str:
+        pass
+
 
 class PrivateVM(Machine):
     """Manages a VM's lifecycle with the help of a start script / command. Only methods that require access to VM instance variables should be added here"""
