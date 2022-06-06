From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] nixos/testing/runTest: Add params option
Date: Mon, 06 Jun 2022 14:16:55 +0000
Message-ID: <176557.patch.df2210aad76d@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/df2210aad76d5d66883ad8d15cd70c107d6b6cc3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/params.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 nixos/lib/testing/params.nix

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
