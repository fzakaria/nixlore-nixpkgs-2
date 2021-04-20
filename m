From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 17:31:04 +0000
Message-ID: <119966.patch.5044f8d84b2b@nixpkgs.nixlore.dev>
In-Reply-To: <119966@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966/commits/5044f8d84b2b6296cc71fffcf1e24af5c6894c76
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 devshell.toml | 19 +++++++++++++++++++
 flake.nix     |  5 +++++
 shell.nix     | 17 +++++++++++++++++
 3 files changed, 41 insertions(+)
 create mode 100644 devshell.toml
 create mode 100644 shell.nix

diff --git a/devshell.toml b/devshell.toml
new file mode 100644
index 000000000000..998a3cad71c0
--- /dev/null
+++ b/devshell.toml
@@ -0,0 +1,19 @@
+[devshell]
+name = "nixpkgs"
+packages = [
+  "fd",
+  "nixpkgs-fmt",
+]
+
+[[commands]]
+name = "fmt"
+help = "Check Nix formatting"
+category = "linters"
+command = "nixpkgs-fmt ${@} ."
+
+[[commands]]
+name = "evalnix"
+help = "Check Nix parsing"
+category = "linters"
+command = "fd --extension nix --exec nix-instantiate --parse --quiet {} >/dev/null"
+
diff --git a/flake.nix b/flake.nix
index 537f91ee5e71..a42e6f50fcfc 100644
--- a/flake.nix
+++ b/flake.nix
@@ -63,6 +63,11 @@
       });
 
       checks.x86_64-linux.tarball = jobs.tarball;
+      devShell = {
+        x86_64-linux = import ./shell.nix { system = "x86_64-linux"; };
+        x86_64-darwin = import ./shell.nix { system = "x86_64-darwin"; };
+        aarch64-linux = import ./shell.nix { system = "aarch64-linux"; };
+      };
 
       htmlDocs = {
         nixpkgsManual = jobs.manual;
diff --git a/shell.nix b/shell.nix
new file mode 100644
index 000000000000..219445ea6c18
--- /dev/null
+++ b/shell.nix
@@ -0,0 +1,17 @@
+{ system ? builtins.currentSystem }:
+let
+  # nixpkgs / devshell is only used for development. Don't add it to the flake.lock.
+  devshellGitRev = "709fe4d04a9101c9d224ad83f73416dce71baf21";
+
+  nixpkgsSrc = ./.;
+
+  devshellSrc = fetchTarball {
+    url = "https://github.com/numtide/devshell/archive/${devshellGitRev}.tar.gz";
+    sha256 = "1px9cqfshfqs1b7ypyxch3s3ymr4xgycy1krrcg7b97rmmszvsqr";
+  };
+
+  pkgs = import nixpkgsSrc { inherit system; };
+  devshell = import devshellSrc { inherit system pkgs; };
+
+in
+devshell.fromTOML ./devshell.toml
