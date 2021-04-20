From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devshell: use good old nix
Date: Tue, 20 Apr 2021 17:31:06 +0000
Message-ID: <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
In-Reply-To: <119966@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966/commits/4c244841ff0d68bbb06b1a8c2c1dfbf882b99625
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 devshell.toml | 19 -------------------
 shell.nix     | 25 ++++++++++++++++++++++++-
 2 files changed, 24 insertions(+), 20 deletions(-)
 delete mode 100644 devshell.toml

diff --git a/devshell.toml b/devshell.toml
deleted file mode 100644
index 998a3cad71c0..000000000000
--- a/devshell.toml
+++ /dev/null
@@ -1,19 +0,0 @@
-[devshell]
-name = "nixpkgs"
-packages = [
-  "fd",
-  "nixpkgs-fmt",
-]
-
-[[commands]]
-name = "fmt"
-help = "Check Nix formatting"
-category = "linters"
-command = "nixpkgs-fmt ${@} ."
-
-[[commands]]
-name = "evalnix"
-help = "Check Nix parsing"
-category = "linters"
-command = "fd --extension nix --exec nix-instantiate --parse --quiet {} >/dev/null"
-
diff --git a/shell.nix b/shell.nix
index ae581b677a18..f4dab104bf80 100644
--- a/shell.nix
+++ b/shell.nix
@@ -19,4 +19,27 @@ let
   devshell = import devshellSrc { inherit system pkgs; };
 
 in
-devshell.fromTOML ./devshell.toml
+devshell.mkShell {
+  devshell = {
+    name = "nixpkgs";
+    packages = with pkgs; [
+      fd
+      nixpkgs-fmt
+    ];
+  };
+
+  commands = [
+    {
+      name = "fmt";
+      help = "Check Nix formatting";
+      category = "linters";
+      command = "nixpkgs-fmt $${@} .";
+    }
+    {
+      name = "evalnix";
+      help = "Check Nix parsing";
+      category = "linters";
+      command = "fd --extension nix --exec nix-instantiate --parse --quiet {} >/dev/null";
+    }
+  ];
+}
