From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nixos/fossil-server: add nixos/tests/fossil-server.nix
Date: Sat, 31 Oct 2020 11:39:06 +0000
Message-ID: <102221.patch.c4e6cc0239ef@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/c4e6cc0239ef6da11533968f49a4f23a37e74cc0
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test for clone, push and pull between server and client
---
 nixos/tests/fossil-server.nix | 83 +++++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 nixos/tests/fossil-server.nix

diff --git a/nixos/tests/fossil-server.nix b/nixos/tests/fossil-server.nix
new file mode 100644
index 000000000000..e97a81c49272
--- /dev/null
+++ b/nixos/tests/fossil-server.nix
@@ -0,0 +1,83 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+let
+  hashes = pkgs.writeText "hashes" ''
+    b5bb9d8014a0f9b1d61e21e796d78dccdf1352f23cd32812f4850b878ae4944c  /project/bar
+    181210f8f9c779c26da1d9b2075bde0127302ee0e3fca38c9a83f5b1dd8e5d3b  /project/123
+  '';
+in {
+  name = "fossil-server";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ uthar ];
+  };
+
+  nodes = {
+    server =
+      { config, ... }: {
+        environment.systemPackages = [ pkgs.fossil ];
+
+        systemd.tmpfiles.rules = [
+          # type path    mode user   group   age arg
+          " d    /museum 0777 fossil fossil  -   -"
+        ];
+
+        services.fossil = {
+          enable = true;
+          repository = "/museum";
+        };
+      };
+
+    client =
+      { pkgs, ... }: {
+        environment.systemPackages = [ pkgs.fossil ];
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("create project.fossil"):
+        server.succeed(
+            "fossil init /museum/project.fossil",
+            "fossil user new hacker hacker@example.org 123456 -R /museum/project.fossil",
+            "fossil user capabilites hacker uv -R /museum/project.fossil",
+            "chown fossil:fossil /museum/project.fossil",
+        )
+
+    with subtest("add file to project.fossil"):
+        server.succeed(
+            "fossil open /museum/project.fossil --workdir /project",
+            "echo foo > /project/bar",
+            "(cd /project && fossil add bar)",
+            "(cd /project && fossil commit -m quux)",
+        )
+
+    with subtest("fossil daemon starts"):
+        server.wait_for_unit("fossil.service")
+
+    server.wait_for_unit("network-online.target")
+    client.wait_for_unit("network-online.target")
+
+    with subtest("client can clone project.fossil"):
+        client.succeed(
+            "fossil clone --save-http-password http://hacker:123456@server:8080/project",
+            "fossil open project.fossil --workdir /project",
+            "echo 123 > /project/123",
+            "sha256sum -c ${hashes}",
+        )
+
+    with subtest("client can commit to fossil server"):
+        client.succeed(
+            "(cd /project && fossil add 123)",
+            "(cd /project && fossil commit -m 123)",
+        )
+
+    with subtest("pushed file is there on server"):
+        server.succeed(
+           "(cd /project && fossil update)",
+           "sha256sum -c ${hashes}",
+        )
+
+  '';
+})
