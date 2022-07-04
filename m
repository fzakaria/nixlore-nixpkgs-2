From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/57] nixos/testing/runTest: Add params option
Date: Mon, 04 Jul 2022 02:12:45 +0000
Message-ID: <180071.patch.cad4ee4c0388@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/cad4ee4c03882b024894e658c744e6c7f85cab6e
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing-python.nix |  1 +
 nixos/lib/testing/params.nix | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 nixos/lib/testing/params.nix

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 8353459d7202..22a1e1f7348a 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -178,6 +178,7 @@ rec {
     ./testing/name.nix
     ./testing/network.nix
     ./testing/nodes.nix
+    ./testing/params.nix
     ./testing/run.nix
     ./testing/testScript.nix
     {
diff --git a/nixos/lib/testing/params.nix b/nixos/lib/testing/params.nix
new file mode 100644
index 000000000000..8d4c4fa34168
--- /dev/null
+++ b/nixos/lib/testing/params.nix
@@ -0,0 +1,21 @@
+{ config, lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+    params = mkOption {
+      description = ''
+        A namespace for ad-hoc definitions that you can override in options
+        such as `interactive` and `matrix.<choice>.values.<name>`.
+
+        These definitions are available in the `params` module argument.
+      '';
+      type = types.lazyAttrsOf types.raw;
+      default = {};
+    };
+  };
+  config = {
+    _module.args.params = config.params;
+  };
+}
