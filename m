From: "Ryan Housand" <rhousand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gickup: init at 0.10.17
Date: Tue, 15 Aug 2023 02:02:19 +0000
Message-ID: <249240.patch.164b8d48da8e@nixpkgs.nixlore.dev>
In-Reply-To: <249240@nixpkgs.nixlore.dev>
References: <249240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249240/commits/164b8d48da8e9e827c4a22ef81c88bc1d0ad2f2d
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
index 0ce71f677689..83d12091e634 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1734,6 +1734,8 @@ with pkgs;
 
   github-copilot-cli = callPackage ../tools/misc/github-copilot-cli { };
 
+  gickup = callPackage ../tools/backup/gickup { };
+
   gfshare = callPackage ../tools/security/gfshare { };
 
   gh-actions-cache = callPackage ../tools/misc/gh-actions-cache { };
