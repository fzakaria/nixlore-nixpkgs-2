From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pulumi: update updater
Date: Sun, 06 Mar 2022 21:02:11 +0000
Message-ID: <163062.patch.fa2393f03111@nixpkgs.nixlore.dev>
In-Reply-To: <163062@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062/commits/fa2393f03111219bf855ca325ac486ad971103bc
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that it can work even with an empty NIX_PATH
---
 pkgs/tools/admin/pulumi/update-pulumi-shell.nix | 8 ++++++++
 pkgs/tools/admin/pulumi/update.sh               | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/admin/pulumi/update-pulumi-shell.nix

diff --git a/pkgs/tools/admin/pulumi/update-pulumi-shell.nix b/pkgs/tools/admin/pulumi/update-pulumi-shell.nix
new file mode 100644
index 000000000000..cf69e640550d
--- /dev/null
+++ b/pkgs/tools/admin/pulumi/update-pulumi-shell.nix
@@ -0,0 +1,8 @@
+{ nixpkgs ? import ../../../.. { } }:
+with nixpkgs;
+mkShell {
+  packages = [
+    pkgs.gh
+  ];
+}
+
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index fadc64cf1dfe..1097759c3bd6 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gh
+#!nix-shell update-pulumi-shell.nix -i bash
 # shellcheck shell=bash
 # Bash 3 compatible for Darwin
 
