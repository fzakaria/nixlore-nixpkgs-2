From: "Quinn Dougherty" <quinnd@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-squiggle: init at 0.5.0
Date: Sun, 16 Oct 2022 14:19:36 +0000
Message-ID: <196277.patch.e0ee1a63612b@nixpkgs.nixlore.dev>
In-Reply-To: <196277@nixpkgs.nixlore.dev>
References: <196277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196277/commits/e0ee1a63612bfcde60511b5f68a251bdd3d47731
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../vscode/extensions/squiggle/default.nix    | 22 +++++++++++++++++++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/squiggle/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0a0de3d980ad..f718c5388da4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11144,6 +11144,12 @@
     githubId = 18196237;
     name = "Quentin Inkling";
   };
+  quinn-dougherty = {
+    email = "quinnd@riseup.net";
+    github = "quinn-dougherty";
+    githubId = 39039420;
+    name = "Quinn Dougherty";
+  };
   qyliss = {
     email = "hi@alyssa.is";
     github = "alyssais";
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e866c25e29d0..e7fe709b4c09 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1955,6 +1955,8 @@ let
         };
       };
 
+      QURI.vscode-squiggle = callPackage ./squiggle { };
+
       redhat.java = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "java";
diff --git a/pkgs/applications/editors/vscode/extensions/squiggle/default.nix b/pkgs/applications/editors/vscode/extensions/squiggle/default.nix
new file mode 100644
index 000000000000..f3c496793eed
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/squiggle/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, vscode-utils
+}:
+let
+  version = "0.5.0";
+in vscode-utils.buildVscodeMarketplaceExtension rec {
+  mktplcRef = {
+    name = "vscode-squiggle";
+    publisher = "QURI";
+    inherit version;
+    sha256 = "sha256-xkl6K2F3lc8bCds4pz/tHRiuAyk8l5HRfp9nxkUj/AI=";
+  };
+
+  meta = with lib; {
+    description = "A simple programming language for intuitive probabilistic estimation";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=QURI.vscode-squiggle";
+    homepage = "https://squiggle-language.com";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
+    maintainers = with maintainers; [ quinn-dougherty ];
+  };
+}
