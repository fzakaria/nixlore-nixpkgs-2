From: "justin.miron" <justin.miron@reddit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tctl: init at 1.16.3
Date: Thu, 20 Oct 2022 22:49:09 +0000
Message-ID: <196989.patch.1610d5f69c5f@nixpkgs.nixlore.dev>
In-Reply-To: <196989@nixpkgs.nixlore.dev>
References: <196989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196989/commits/1610d5f69c5f04eec9536b80e78ee1f63485a7c2
X-GitHub-Login: justinmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 ++++++
 pkgs/tools/admin/tctl/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/admin/tctl/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 426ffbe7666f..91649b792bb5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6869,6 +6869,12 @@
     githubId = 7183441;
     name = "Justin Lovinger";
   };
+  justinmir = {
+    email = "justinmiron@protonmail.com";
+    github = "justinmir";
+    githubId = 8886628;
+    name = "Justin Miron";
+  };
   justinwoo = {
     email = "moomoowoo@gmail.com";
     github = "justinwoo";
diff --git a/pkgs/tools/admin/tctl/default.nix b/pkgs/tools/admin/tctl/default.nix
new file mode 100644
index 000000000000..1e2d83245414
--- /dev/null
+++ b/pkgs/tools/admin/tctl/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "go-tctl";
+  version = "1.16.3";
+
+  src = fetchFromGitHub {
+    owner = "temporalio";
+    repo = "tctl";
+    rev = "v${version}";
+    sha256 = "sha256-GZTCxHs2/HeQIYRkhGzNYYyCd/vcGRey2lsFU7fV4gM=";
+  };
+
+  vendorSha256 = "sha256-9bgovXVj+qddfDSI4DTaNYH4H8Uc4DZqeVYG5TWXTNw=";
+
+  subPackages = [ "cmd/tctl" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/temporalio/tctl";
+    description = "Temporal CLI to perform various tasks on a Temporal Server";
+    maintainers = with maintainers; [ justinmir ];
+    license = licenses.mit;
+    mainProgram = "tctl";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f410a459bb53..66334555fb0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36979,6 +36979,8 @@ with pkgs;
 
   tcat = callPackage ../tools/misc/tcat { };
 
+  tctl = callPackage ../tools/admin/tctl { };
+
   tellico = libsForQt5.callPackage ../applications/misc/tellico { };
 
   termpdfpy = python3Packages.callPackage ../applications/misc/termpdf.py {};
