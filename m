From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix patch typo
Date: Mon, 25 Jul 2022 00:20:36 +0000
Message-ID: <182750.patch.975a2313538b@nixpkgs.nixlore.dev>
In-Reply-To: <182750@nixpkgs.nixlore.dev>
References: <182750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182750/commits/975a2313538b2f5df0d3b29c330559e32d9b476c
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/aws-sam-cli/default.nix |  2 +-
 .../use_forward_comatible_log_silencing.patch | 19 -------------------
 ...use_forward_compatible_log_silencing.patch | 19 +++++++++++++++++++
 3 files changed, 20 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/tools/aws-sam-cli/use_forward_comatible_log_silencing.patch
 create mode 100644 pkgs/development/tools/aws-sam-cli/use_forward_compatible_log_silencing.patch

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 92e427e55386..f82279a627b6 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -44,7 +44,7 @@ python3.pkgs.buildPythonApplication rec {
     # Werkzeug >= 2.1.0 breaks the `sam local start-lambda` command because
     # aws-sam-cli uses a "WERKZEUG_RUN_MAIN" hack to suppress flask output.
     # (https://github.com/cs01/gdbgui/issues/425)
-    ./use_forward_comatible_log_silencing.patch
+    ./use_forward_compatible_log_silencing.patch
   ];
 
   # fix over-restrictive version bounds
diff --git a/pkgs/development/tools/aws-sam-cli/use_forward_comatible_log_silencing.patch b/pkgs/development/tools/aws-sam-cli/use_forward_comatible_log_silencing.patch
deleted file mode 100644
index 76297875f36a..000000000000
--- a/pkgs/development/tools/aws-sam-cli/use_forward_comatible_log_silencing.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/samcli/local/services/base_local_service.py b/samcli/local/services/base_local_service.py
-index 7b1ab95895d1..76812f02e00a 100644
---- a/samcli/local/services/base_local_service.py
-+++ b/samcli/local/services/base_local_service.py
-@@ -56,9 +56,11 @@ class BaseLocalService:
- 
-         LOG.debug("Localhost server is starting up. Multi-threading = %s", multi_threaded)
- 
--        # This environ signifies we are running a main function for Flask. This is true, since we are using it within
--        # our cli and not on a production server.
--        os.environ["WERKZEUG_RUN_MAIN"] = "true"
-+        # Suppress flask dev server output in a forward-compatible way
-+        # Source: https://github.com/cs01/gdbgui/issues/425#issuecomment-1119836533
-+        import flask.cli
-+
-+        flask.cli.show_server_banner = lambda *args: None
- 
-         self._app.run(threaded=multi_threaded, host=self.host, port=self.port)
- 
diff --git a/pkgs/development/tools/aws-sam-cli/use_forward_compatible_log_silencing.patch b/pkgs/development/tools/aws-sam-cli/use_forward_compatible_log_silencing.patch
new file mode 100644
index 000000000000..76297875f36a
--- /dev/null
+++ b/pkgs/development/tools/aws-sam-cli/use_forward_compatible_log_silencing.patch
@@ -0,0 +1,19 @@
+diff --git a/samcli/local/services/base_local_service.py b/samcli/local/services/base_local_service.py
+index 7b1ab95895d1..76812f02e00a 100644
+--- a/samcli/local/services/base_local_service.py
++++ b/samcli/local/services/base_local_service.py
+@@ -56,9 +56,11 @@ class BaseLocalService:
+ 
+         LOG.debug("Localhost server is starting up. Multi-threading = %s", multi_threaded)
+ 
+-        # This environ signifies we are running a main function for Flask. This is true, since we are using it within
+-        # our cli and not on a production server.
+-        os.environ["WERKZEUG_RUN_MAIN"] = "true"
++        # Suppress flask dev server output in a forward-compatible way
++        # Source: https://github.com/cs01/gdbgui/issues/425#issuecomment-1119836533
++        import flask.cli
++
++        flask.cli.show_server_banner = lambda *args: None
+ 
+         self._app.run(threaded=multi_threaded, host=self.host, port=self.port)
+ 
