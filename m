From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: Fix wait_for_window() when X is running as non-root
Date: Fri, 11 Dec 2020 21:51:31 +0000
Message-ID: <106686.patch.80a0f79054dc@nixpkgs.nixlore.dev>
In-Reply-To: <106686@nixpkgs.nixlore.dev>
References: <106686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106686/commits/80a0f79054dcbd954a57bc382a6ba5d12309b6d1
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #106685
---
 nixos/lib/test-driver/test-driver.py | 12 ++++---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/wait_for_window.nix      | 47 ++++++++++++++++++++++++++++
 3 files changed, 56 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/wait_for_window.nix

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 96b75a49928f..26499d77b260 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -818,16 +818,20 @@ class Machine:
         with self.nested("waiting for the X11 server"):
             retry(check_x)
 
-    def get_window_names(self) -> List[str]:
+    def get_window_names(self, user: str = "root") -> List[str]:
+        env = self.systemctl("show-environment", user)[1].splitlines()
+        filtered_env = (x for x in env if x.startswith("XAUTHORITY="))
         return self.succeed(
-            r"xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'"
+            r"sudo -u {} env {} xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'".format(
+                user, " ".join(filtered_env)
+            )
         ).splitlines()
 
-    def wait_for_window(self, regexp: str) -> None:
+    def wait_for_window(self, regexp: str, user: str = "root") -> None:
         pattern = re.compile(regexp)
 
         def window_is_visible(last_try: bool) -> bool:
-            names = self.get_window_names()
+            names = self.get_window_names(user)
             if last_try:
                 self.log(
                     "Last chance to match {} on the window list,".format(regexp)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 807a4bcdd9b8..49d48fffc2a1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -392,6 +392,7 @@ in
   vector = handleTest ./vector.nix {};
   victoriametrics = handleTest ./victoriametrics.nix {};
   virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
+  wait_for_window = handleTest ./wait_for_window.nix {};
   wasabibackend = handleTest ./wasabibackend.nix {};
   wireguard = handleTest ./wireguard {};
   wordpress = handleTest ./wordpress.nix {};
diff --git a/nixos/tests/wait_for_window.nix b/nixos/tests/wait_for_window.nix
new file mode 100644
index 000000000000..09de70a67607
--- /dev/null
+++ b/nixos/tests/wait_for_window.nix
@@ -0,0 +1,47 @@
+# This tests the test-framework's wait_for_window().
+# This is a regression test for https://github.com/NixOS/nixpkgs/issues/106685
+
+let
+  common = {
+    services.xserver = {
+      enable = true;
+      desktopManager.gnome3.enable = true;
+      displayManager.autoLogin = {
+        enable = true;
+        user = "alice";
+      };
+    };
+    users.users.alice.isNormalUser = true;
+    virtualisation.memorySize = 1024;
+  };
+  configs = {
+    lightdm = {
+      imports = [ common ];
+      services.xserver.displayManager.lightdm.enable = true;
+    };
+    gdmwayland = {
+      imports = [ common ];
+      services.xserver.displayManager.gdm = {
+        enable = true;
+        wayland = true;
+      };
+    };
+    gdmxorg = {
+      imports = [ common ];
+      services.xserver.displayManager.gdm = {
+        enable = true;
+        wayland = false;
+      };
+    };
+  };
+in builtins.mapAttrs (name: config:
+  import ./make-test-python.nix {
+    inherit name;
+    machine = {
+      imports = [ config ];
+      networking.hostName = name;
+    };
+    testScript = ''
+      ${name}.wait_for_window("GNOME Shell", "alice")
+    '';
+  } { }) configs
