From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vscode-registries: init
Date: Mon, 03 May 2021 09:39:40 +0000
Message-ID: <121583.patch.5e3d3f757e71@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583/commits/5e3d3f757e7174c34ce7d1636ad3d171cfcb4aad
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extension-registries/default.nix          | 5 +++++
 .../vscode/extension-registries/standalone/default.nix       | 2 ++
 .../extension-registries/upstream-releases/default.nix       | 2 ++
 pkgs/top-level/all-packages.nix                              | 1 +
 4 files changed, 10 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/standalone/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/upstream-releases/default.nix

diff --git a/pkgs/applications/editors/vscode/extension-registries/default.nix b/pkgs/applications/editors/vscode/extension-registries/default.nix
new file mode 100644
index 000000000000..b141176e62e3
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/default.nix
@@ -0,0 +1,5 @@
+{ lib, callPackage }:
+{
+  standalone = lib.recurseIntoAttrs (callPackage ./standalone { });
+  upstream-releases = lib.recurseIntoAttrs (callPackage ./upstream-releases { });
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/standalone/default.nix b/pkgs/applications/editors/vscode/extension-registries/standalone/default.nix
new file mode 100644
index 000000000000..2d98ebc99fc0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/standalone/default.nix
@@ -0,0 +1,2 @@
+{}:
+{ }
diff --git a/pkgs/applications/editors/vscode/extension-registries/upstream-releases/default.nix b/pkgs/applications/editors/vscode/extension-registries/upstream-releases/default.nix
new file mode 100644
index 000000000000..2d98ebc99fc0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/upstream-releases/default.nix
@@ -0,0 +1,2 @@
+{}:
+{ }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50f1114d31b5..9055463e9c5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32592,6 +32592,7 @@ with pkgs;
 
   vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
 
+  vscode-registries = recurseIntoAttrs (callPackage ../applications/editors/vscode/extension-registries { });
   vscode-registry-commons = callPackage ../applications/editors/vscode/extension-registries/commons { };
 
   vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
