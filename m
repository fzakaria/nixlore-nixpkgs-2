From: "Ryan Housand" <rhousand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] gickup: init at 0.10.17
Date: Tue, 15 Aug 2023 21:50:34 +0000
Message-ID: <249406.patch.0c2b061f9781@nixpkgs.nixlore.dev>
In-Reply-To: <249406@nixpkgs.nixlore.dev>
References: <249406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249406/commits/0c2b061f9781c830e1f870b42c757d9c73d957ef
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/gickup/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/backup/gickup/default.nix

diff --git a/pkgs/tools/backup/gickup/default.nix b/pkgs/tools/backup/gickup/default.nix
new file mode 100644
index 000000000000..d362d8bd5201
--- /dev/null
+++ b/pkgs/tools/backup/gickup/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "gickup";
+  version = "0.10.17";
+
+  src = fetchFromGitHub {
+    owner = "cooperspencer";
+    repo = "gickup";
+    rev = "v${version}";
+    sha256 = "sha256-tiQmb7bBWb99k23lS+d+YR14y4YeYPWqccl/2DLv7Dk=";
+  };
+
+  vendorSha256 = "sha256-DWGrs/ZKMKgVfwU7W+dktLELbW9Co7cmDy9pWVP5p2w=";
+
+  meta = with lib; {
+    description = "Backup all your repositories with Ease.";
+    homepage = "https://github.com/cooperspencer/gickup";
+    maintainers = with maintainers; [ rhousand ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f8b9fc5160d..ee19213b94b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1734,6 +1734,8 @@ with pkgs;
 
   github-copilot-cli = callPackage ../tools/misc/github-copilot-cli { };
 
+  gickup = callPackage ../tools/backup/gickup { };
+
   gfshare = callPackage ../tools/security/gfshare { };
 
   gh-actions-cache = callPackage ../tools/misc/gh-actions-cache { };
