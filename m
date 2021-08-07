From: "Benjamin Asbach" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isso: added a test to verify that the server is able to start and a generated javascript file is available
Date: Sat, 07 Aug 2021 05:04:57 +0000
Message-ID: <132974.patch.c1a7bbc38f62@nixpkgs.nixlore.dev>
In-Reply-To: <132974@nixpkgs.nixlore.dev>
References: <132974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974/commits/c1a7bbc38f62033eeb51a644e300969bf4efd3cf
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/isso.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 nixos/tests/isso.nix

diff --git a/nixos/tests/isso.nix b/nixos/tests/isso.nix
new file mode 100644
index 000000000000..e9a68dca3714
--- /dev/null
+++ b/nixos/tests/isso.nix
@@ -0,0 +1,28 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "isso";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ asbachb ];
+  };
+
+  machine = { config, pkgs, ... }: {
+    environment.systemPackages = [ pkgs.isso ];
+  };
+
+  testScript = let
+    issoConfig = pkgs.writeText "minimal-isso.conf" ''
+      [general]
+      dbpath = /tmp/isso-comments.db
+      host = http://localhost
+    '';
+
+    port = 8080;
+  in
+  ''
+    machine.succeed("isso -c ${issoConfig} &")
+
+    machine.wait_for_open_port("${toString port}")
+
+    machine.succeed("curl --fail http://localhost:${toString port}/?uri")
+    machine.succeed("curl --fail http://localhost:${toString port}/js/embed.min.js")
+  '';
+})
