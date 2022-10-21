From: "Sebastian Wendel" <nix@sourceindex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nimPackages.shell: init at 0.5.0
Date: Fri, 21 Oct 2022 15:11:06 +0000
Message-ID: <197076.patch.324db8c9dec4@nixpkgs.nixlore.dev>
In-Reply-To: <197076@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076/commits/324db8c9dec4ddd41f4f5c44e748680e0f545670
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/shell/default.nix | 8 ++++++++
 pkgs/top-level/nim-packages.nix                 | 2 ++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/development/nim-packages/shell/default.nix

diff --git a/pkgs/development/nim-packages/shell/default.nix b/pkgs/development/nim-packages/shell/default.nix
new file mode 100644
index 000000000000..03a8b23a2434
--- /dev/null
+++ b/pkgs/development/nim-packages/shell/default.nix
@@ -0,0 +1,8 @@
+{fetchFromGitHub}:
+
+fetchFromGitHub {
+  owner = "Vindaar";
+  repo = "shell";
+  rev = "b9f0e9691241639638743c7c9f289797bdbd92b1";
+  hash = "sha256-Sr5nvDm7LiuCu1pVIXZ8+Xm4GiR7WroljCRo7awfr+4=";
+}
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 85140f4155b0..8f9fde9cfecb 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -70,6 +70,8 @@ lib.makeScope newScope (self:
 
     segmentation = callPackage ../development/nim-packages/segmentation { };
 
+    shell = callPackage ../development/nim-packages/shell { };
+
     snappy =
       callPackage ../development/nim-packages/snappy { inherit (pkgs) snappy; };
 
