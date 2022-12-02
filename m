From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] git-lfs: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:18 +0000
Message-ID: <204038.patch.5f3cf8eb59cd@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/5f3cf8eb59cdd3256f91bd6fdc2fd20a2496d24d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-lfs/default.nix         | 55 +++++++++++++++++++
 .../version-management/git-lfs/default.nix    | 55 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 56 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-lfs/default.nix
 delete mode 100644 pkgs/applications/version-management/git-lfs/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-lfs/default.nix b/pkgs/applications/version-management/git-and-tools/git-lfs/default.nix
new file mode 100644
index 000000000000..bbb7d29422aa
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-lfs/default.nix
@@ -0,0 +1,55 @@
+{ lib, buildGoModule, fetchFromGitHub, asciidoctor, installShellFiles, git, testers, git-lfs }:
+
+buildGoModule rec {
+  pname = "git-lfs";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "git-lfs";
+    repo = "git-lfs";
+    rev = "v${version}";
+    hash = "sha256-r1z97sgqo1IyR0oW5b3bMGTUHGE8U+hrWgQ0Su9FRrw=";
+  };
+
+  vendorHash = "sha256-did6qAUawmQ/juLzJWIXGzmErj9tBKgM7HROTezX+tw=";
+
+  nativeBuildInputs = [ asciidoctor installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/git-lfs/git-lfs/v${lib.versions.major version}/config.Vendor=${version}"
+  ];
+
+  subPackages = [ "." ];
+
+  preBuild = ''
+    GOARCH= go generate ./commands
+  '';
+
+  postBuild = ''
+    make man
+  '';
+
+  checkInputs = [ git ];
+
+  preCheck = ''
+    unset subPackages
+  '';
+
+  postInstall = ''
+    installManPage man/man*/*
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = git-lfs;
+  };
+
+  meta = with lib; {
+    description = "Git extension for versioning large files";
+    homepage = "https://git-lfs.github.com/";
+    changelog = "https://github.com/git-lfs/git-lfs/raw/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ twey marsam ];
+  };
+}
diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
deleted file mode 100644
index bbb7d29422aa..000000000000
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, asciidoctor, installShellFiles, git, testers, git-lfs }:
-
-buildGoModule rec {
-  pname = "git-lfs";
-  version = "3.3.0";
-
-  src = fetchFromGitHub {
-    owner = "git-lfs";
-    repo = "git-lfs";
-    rev = "v${version}";
-    hash = "sha256-r1z97sgqo1IyR0oW5b3bMGTUHGE8U+hrWgQ0Su9FRrw=";
-  };
-
-  vendorHash = "sha256-did6qAUawmQ/juLzJWIXGzmErj9tBKgM7HROTezX+tw=";
-
-  nativeBuildInputs = [ asciidoctor installShellFiles ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/git-lfs/git-lfs/v${lib.versions.major version}/config.Vendor=${version}"
-  ];
-
-  subPackages = [ "." ];
-
-  preBuild = ''
-    GOARCH= go generate ./commands
-  '';
-
-  postBuild = ''
-    make man
-  '';
-
-  checkInputs = [ git ];
-
-  preCheck = ''
-    unset subPackages
-  '';
-
-  postInstall = ''
-    installManPage man/man*/*
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = git-lfs;
-  };
-
-  meta = with lib; {
-    description = "Git extension for versioning large files";
-    homepage = "https://git-lfs.github.com/";
-    changelog = "https://github.com/git-lfs/git-lfs/raw/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ twey marsam ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 351e8ef5bb21..78f7f198841b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1718,7 +1718,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  git-lfs = lowPrio (callPackage ../applications/version-management/git-lfs { });
+  git-lfs = lowPrio (callPackage ../applications/version-management/git-and-tools/git-lfs { });
 
   git-my = callPackage ../applications/version-management/git-and-tools/git-my { };
 
