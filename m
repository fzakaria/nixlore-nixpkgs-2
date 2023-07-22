From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nixos/tests/all-tests: group all container tests
Date: Sat, 22 Jul 2023 20:41:26 +0000
Message-ID: <244907.patch.734f8d3c3d54@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/734f8d3c3d54c345f6922a1900213fcdd614125e
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes building them much easier for test.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/tests/all-tests.nix | 35 +++++++++++++++++++----------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ea6cb182ad0a..2d646e7b1464 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -205,22 +205,25 @@ in {
   connman = handleTest ./connman.nix {};
   consul = handleTest ./consul.nix {};
   consul-template = handleTest ./consul-template.nix {};
-  containers-bridge = handleTest ./containers-bridge.nix {};
-  containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
-  containers-ephemeral = handleTest ./containers-ephemeral.nix {};
-  containers-extra_veth = handleTest ./containers-extra_veth.nix {};
-  containers-hosts = handleTest ./containers-hosts.nix {};
-  containers-imperative = handleTest ./containers-imperative.nix {};
-  containers-ip = handleTest ./containers-ip.nix {};
-  containers-macvlans = handleTest ./containers-macvlans.nix {};
-  containers-names = handleTest ./containers-names.nix {};
-  containers-nested = handleTest ./containers-nested.nix {};
-  containers-physical_interfaces = handleTest ./containers-physical_interfaces.nix {};
-  containers-portforward = handleTest ./containers-portforward.nix {};
-  containers-reloadable = handleTest ./containers-reloadable.nix {};
-  containers-restart_networking = handleTest ./containers-restart_networking.nix {};
-  containers-tmpfs = handleTest ./containers-tmpfs.nix {};
-  containers-unified-hierarchy = handleTest ./containers-unified-hierarchy.nix {};
+  # Containers related tests.
+  containers = {
+    bridge = handleTest ./containers-bridge.nix {};
+    custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
+    ephemeral = handleTest ./containers-ephemeral.nix {};
+    extra_veth = handleTest ./containers-extra_veth.nix {};
+    hosts = handleTest ./containers-hosts.nix {};
+    imperative = handleTest ./containers-imperative.nix {};
+    ip = handleTest ./containers-ip.nix {};
+    macvlans = handleTest ./containers-macvlans.nix {};
+    names = handleTest ./containers-names.nix {};
+    nested = handleTest ./containers-nested.nix {};
+    physical_interfaces = handleTest ./containers-physical_interfaces.nix {};
+    portforward = handleTest ./containers-portforward.nix {};
+    reloadable = handleTest ./containers-reloadable.nix {};
+    restart_networking = handleTest ./containers-restart_networking.nix {};
+    tmpfs = handleTest ./containers-tmpfs.nix {};
+    unified-hierarchy = handleTest ./containers-unified-hierarchy.nix {};
+  };
   convos = handleTest ./convos.nix {};
   corerad = handleTest ./corerad.nix {};
   coturn = handleTest ./coturn.nix {};
