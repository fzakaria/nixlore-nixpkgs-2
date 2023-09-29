From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] firectl: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:30 +0000
Message-ID: <257958.patch.7aba5da1420a@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/7aba5da1420ae8093e15a9b58241edd4f2726a07
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/firectl/default.nix        | 28 -------------------
 pkgs/by-name/fi/firectl/package.nix           | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/firectl/default.nix
 create mode 100644 pkgs/by-name/fi/firectl/package.nix

diff --git a/pkgs/applications/virtualization/firectl/default.nix b/pkgs/applications/virtualization/firectl/default.nix
deleted file mode 100644
index 66ab59e58bd8..000000000000
--- a/pkgs/applications/virtualization/firectl/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "firectl";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "firecracker-microvm";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-3MNNgFRq4goWdHFyqWNMAl2K0eKfd03BF05i82FIzNE=";
-  };
-
-  vendorHash = "sha256-rD+QCQKgCZU5ktItV8NYqoyQPR7lk8sutvJwSJxFfZQ=";
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A command-line tool to run Firecracker microVMs";
-    homepage = "https://github.com/firecracker-microvm/firectl";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ xrelkd ];
-  };
-}
diff --git a/pkgs/by-name/fi/firectl/package.nix b/pkgs/by-name/fi/firectl/package.nix
new file mode 100644
index 000000000000..66ab59e58bd8
--- /dev/null
+++ b/pkgs/by-name/fi/firectl/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "firectl";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "firecracker-microvm";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-3MNNgFRq4goWdHFyqWNMAl2K0eKfd03BF05i82FIzNE=";
+  };
+
+  vendorHash = "sha256-rD+QCQKgCZU5ktItV8NYqoyQPR7lk8sutvJwSJxFfZQ=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A command-line tool to run Firecracker microVMs";
+    homepage = "https://github.com/firecracker-microvm/firectl";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ xrelkd ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c4ed2cd1385..f37ea7c500c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5340,8 +5340,6 @@ with pkgs;
 
   firecracker = callPackage ../applications/virtualization/firecracker { };
 
-  firectl = callPackage ../applications/virtualization/firectl { };
-
   firestarter = callPackage ../applications/misc/firestarter { };
 
   fits-cloudctl = callPackage ../tools/admin/fits-cloudctl { };
