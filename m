From: "Walter Franzini" <5097668+wfranzini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-bug-migration: init at 0.3.4
Date: Fri, 30 Dec 2022 15:32:11 +0000
Message-ID: <208372.patch.5d250a75e955@nixpkgs.nixlore.dev>
In-Reply-To: <208372@nixpkgs.nixlore.dev>
References: <208372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208372/commits/5d250a75e955368ff212565259cd440d2c565f3b
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-bug-migration is the migration tool for git-bug, since git-bug
storage format is not forward compatible.
---
 .../git-bug-migration/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-bug-migration/default.nix

diff --git a/pkgs/applications/version-management/git-bug-migration/default.nix b/pkgs/applications/version-management/git-bug-migration/default.nix
new file mode 100644
index 000000000000..e787f3f4be7e
--- /dev/null
+++ b/pkgs/applications/version-management/git-bug-migration/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "git-bug-migration";
+  version = "v0.3.4"; # the `rev` below pins the version of the source to get
+  rev = "e8931156bcbdef8515470d1e18c12391335a235a";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "MichaelMure";
+    repo = "git-bug-migration";
+    sha256 = "1m2dbmxm7ijibsa3vsr3al776hi8c0ajsz8cvg1r3lf29nnn1q10";
+  };
+
+  vendorSha256 = "sha256-Hid9OK91LNjLmDHam0ZlrVQopVOsqbZ+BH2rfQi5lS0=";
+
+  doCheck = false;
+
+  ldflags = [
+    "-X github.com/MichaelMure/git-bug-migration/commands.GitCommit=${rev}"
+    "-X github.com/MichaelMure/git-bug-migration/commands.GitLastTag=${version}"
+    "-X github.com/MichaelMure/git-bug-migration/commands.GitExactTag=${version}"
+  ];
+
+  postInstall = ''
+  '';
+
+  meta = with lib; {
+    description = "Migration tool for git-bug, to break things and move forward";
+    homepage = "https://github.com/MichaelMure/git-bug-migration";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ royneary ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3c3409e7bf7..744becd86a9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1682,6 +1682,8 @@ with pkgs;
 
   git-bug = callPackage ../applications/version-management/git-bug { };
 
+  git-bug-migration = callPackage ../applications/version-management/git-bug-migration { };
+
   git-chglog = callPackage ../applications/version-management/git-chglog { };
 
   git-cinnabar = callPackage ../applications/version-management/git-cinnabar {
