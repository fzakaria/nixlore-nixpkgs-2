From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfrog-cli: init at 2.29.2
Date: Wed, 16 Nov 2022 14:05:24 +0000
Message-ID: <201494.patch.022792b23d6f@nixpkgs.nixlore.dev>
In-Reply-To: <201494@nixpkgs.nixlore.dev>
References: <201494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201494/commits/022792b23d6f29000c296131ba25219088f1d19c
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/jfrog-cli/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/misc/jfrog-cli/default.nix

diff --git a/pkgs/development/tools/misc/jfrog-cli/default.nix b/pkgs/development/tools/misc/jfrog-cli/default.nix
new file mode 100644
index 000000000000..5e848f3d4be9
--- /dev/null
+++ b/pkgs/development/tools/misc/jfrog-cli/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "jfrog-cli";
+  version = "2.29.2";
+
+  src = fetchFromGitHub {
+    owner = "jfrog";
+    repo = "jfrog-cli";
+    rev = "v${version}";
+    hash = "sha256-E7bajdWBBlqSV76on3M9DLtm0R1WE1mRVKDSo/y+6E0=";
+  };
+
+  CGO_ENABLED = 0;
+
+  vendorHash = "sha256-QLqAbIyudQzav5vmUpLRlDuFJF+DqDZzm+f6KGThjlk=";
+
+  ldflags = [ "-s" "-w" "-extldflags '-static'" ];
+
+  postBuild = ''
+    mv $GOPATH/bin/{jfrog-cli,jf}
+  '';
+
+  # Most of them seem to require network access.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A client that provides a simple interface that automates access to the JFrog products";
+    homepage = "https://github.com/jfrog/jfrog-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [terlar];
+    mainProgram = "jf";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 753c5d237ff0..521188190656 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8168,6 +8168,8 @@ with pkgs;
 
   jfmt = callPackage ../development/tools/jfmt { };
 
+  jfrog-cli = callPackage ../development/tools/misc/jfrog-cli { };
+
   jfsutils = callPackage ../tools/filesystems/jfsutils { };
 
   jhead = callPackage ../tools/graphics/jhead { };
