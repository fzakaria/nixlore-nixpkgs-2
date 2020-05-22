From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-containers: add test checking that overlays work in containers
Date: Fri, 22 May 2020 18:14:20 +0000
Message-ID: <88619.patch.0eec48c89a14@nixpkgs.nixlore.dev>
In-Reply-To: <88619@nixpkgs.nixlore.dev>
References: <88619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88619/commits/0eec48c89a147ccc057d9512b6b51aef104ae952
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/containers-nixpkgs-overlays.nix | 43 +++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/tests/containers-nixpkgs-overlays.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b4a4f450ac4d..3977006c43cd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -52,6 +52,7 @@ in
   consul = handleTest ./consul.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
   containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
+  containers-nixpkgs-overlays.nix = handleTest ./containers-nixpkgs-overlays.nix {};
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
   containers-extra_veth = handleTest ./containers-extra_veth.nix {};
   containers-hosts = handleTest ./containers-hosts.nix {};
diff --git a/nixos/tests/containers-nixpkgs-overlays.nix b/nixos/tests/containers-nixpkgs-overlays.nix
new file mode 100644
index 000000000000..59c50f6ffb13
--- /dev/null
+++ b/nixos/tests/containers-nixpkgs-overlays.nix
@@ -0,0 +1,43 @@
+# Test for nixpkgs overlays inside NixOS containers.
+
+import ./make-test-python.nix ({ pkgs, lib, ...} : let
+
+  customHello = pkgs.hello.overrideAttrs(old: {
+    name = "custom-hello";
+  });
+
+in {
+  name = "containers-hosts";
+  meta = with lib.maintainers; {
+    maintainers = [ adisbladis ];
+  };
+
+  machine =
+    { ... }:
+    {
+      virtualisation.memorySize = 256;
+      virtualisation.vlans = [];
+
+      containers.simple = {
+        autoStart = true;
+        config = {pkgs, config, ... }: {
+          nixpkgs.overlays = [(self: super: {
+            hello = customHello;
+          })];
+
+          environment.systemPackages = [
+            pkgs.hello
+          ];
+        };
+      };
+
+    };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("default.target")
+    machine.succeed(
+        "test $(nixos-container run simple -- readlink -f /run/current-system/sw/bin/hello) = ${customHello}/bin/hello"
+    )
+  '';
+})
