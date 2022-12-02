From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] git-sizer: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:25 +0000
Message-ID: <204038.patch.18df6097bd2f@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/18df6097bd2f7ef59f71fd5e92f68f116ca4e9bc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-sizer/default.nix       | 30 +++++++++++++++++++
 .../version-management/git-sizer/default.nix  | 30 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 31 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-sizer/default.nix
 delete mode 100644 pkgs/applications/version-management/git-sizer/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-sizer/default.nix b/pkgs/applications/version-management/git-and-tools/git-sizer/default.nix
new file mode 100644
index 000000000000..ed7239b80cb3
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-sizer/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub, testers, git-sizer }:
+
+buildGoModule rec {
+  pname = "git-sizer";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-On7QBTzKfnuuzwMQ8m1odxGqfIKL+EDg5V05Kxuhmqw=";
+  };
+
+  vendorSha256 = "sha256-oRlsD99XiI/0ZWibjyRcycmGab+vMbXrV5hIdIyUDYg=";
+
+  ldflags = [ "-s" "-w" "-X main.BuildVersion=${version}" ];
+
+  doCheck = false;
+
+  passthru.tests.vesion = testers.testVersion {
+    package = git-sizer;
+  };
+
+  meta = with lib; {
+    description = "Compute various size metrics for a Git repository";
+    homepage = "https://github.com/github/git-sizer";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthewbauer ];
+  };
+}
diff --git a/pkgs/applications/version-management/git-sizer/default.nix b/pkgs/applications/version-management/git-sizer/default.nix
deleted file mode 100644
index ed7239b80cb3..000000000000
--- a/pkgs/applications/version-management/git-sizer/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, git-sizer }:
-
-buildGoModule rec {
-  pname = "git-sizer";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "github";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-On7QBTzKfnuuzwMQ8m1odxGqfIKL+EDg5V05Kxuhmqw=";
-  };
-
-  vendorSha256 = "sha256-oRlsD99XiI/0ZWibjyRcycmGab+vMbXrV5hIdIyUDYg=";
-
-  ldflags = [ "-s" "-w" "-X main.BuildVersion=${version}" ];
-
-  doCheck = false;
-
-  passthru.tests.vesion = testers.testVersion {
-    package = git-sizer;
-  };
-
-  meta = with lib; {
-    description = "Compute various size metrics for a Git repository";
-    homepage = "https://github.com/github/git-sizer";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthewbauer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5268a5548611..cd40d36ef530 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1771,7 +1771,7 @@ with pkgs;
     openssl = openssl_1_1;
   };
 
-  git-sizer = callPackage ../applications/version-management/git-sizer { };
+  git-sizer = callPackage ../applications/version-management/git-and-tools/git-sizer { };
 
   git-standup = callPackage ../applications/version-management/git-and-tools/git-standup { };
 
