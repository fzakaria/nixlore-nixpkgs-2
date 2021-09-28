From: "Matthew Kenigsberg" <matthewkenigsberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] (squash) move sleep()
Date: Tue, 28 Sep 2021 17:12:38 +0000
Message-ID: <139788.patch.da3e07b74592@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788/commits/da3e07b745928fa24205689ac1da9c3917720559
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sleep() could be put in ExecuteMixin, but doing so would require adding
an abstract method to Machine. Since sleep() is only called once in
PrivateVM, just move it there
---
 nixos/lib/test-driver/test-driver.py | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 9ffa22f29d7c..8098d62749c2 100755
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -438,10 +438,6 @@ class Machine(ABC):
         my_attrs.update(attrs)
         return rootlog.nested(msg, my_attrs)
 
-    def sleep(self, secs: int) -> None:
-        # We want to sleep in *guest* time, not *host* time.
-        self.succeed(f"sleep {secs}")
-
     def forward_port(self, host_port: int = 8080, guest_port: int = 80) -> None:
         """Forward a TCP port on the host to a TCP port on the guest.
         Useful during interactive testing.
@@ -1075,6 +1071,10 @@ class PrivateVM(Machine):
         self.send_monitor_command("quit")
         self.wait_for_shutdown()
 
+    def sleep(self, secs: int) -> None:
+        # We want to sleep in *guest* time, not *host* time.
+        self.succeed(f"sleep {secs}")
+
 
 class VM(PrivateVM, MonitorMixin, ExecuteMixin):
     def __init__(
