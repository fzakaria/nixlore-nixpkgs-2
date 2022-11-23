From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-remote-ipld: init at unstable-2022-06-21
Date: Wed, 23 Nov 2022 12:20:21 +0000
Message-ID: <202510.patch.70e4a93f5626@nixpkgs.nixlore.dev>
In-Reply-To: <202510@nixpkgs.nixlore.dev>
References: <202510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202510/commits/70e4a93f56266dd5cb8ac05590a2e06eb6a17b76
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../git-and-tools/git-remote-ipld/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-remote-ipld/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-ipld/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-ipld/default.nix
new file mode 100644
index 000000000000..e469b7a22d5e
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-remote-ipld/default.nix
@@ -0,0 +1,37 @@
+{ buildGoModule
+, fetchFromGitHub
+, fetchpatch
+, lib
+}:
+
+buildGoModule rec {
+  pname = "git-remote-ipld";
+  version = "unstable-2022-06-21";
+
+  src = fetchFromGitHub {
+    owner = "ipfs-shipyard";
+    repo = pname;
+    rev = "304abe54d48e49b87b40f962749d5a96a2c6edd7";
+    hash = "sha256-9DgbRdH+2bFLgTSBdyMGTyns8AjASQAvj1WLlX6nVTU=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "fix-nil-shell.patch";
+      url = "https://github.com/ipfs-shipyard/git-remote-ipld/commit/2b44cb286bcc601b46d5d1f9e9150e227ab96e47.patch";
+      hash = "sha256-eBz9x7z4hEUJRYAIvLvNQvOXuodLeh8gCJ4QdG+TFuY=";
+    })
+  ];
+
+  # needs IPFS daemon
+  doCheck = false;
+
+  vendorHash = "sha256-LpQYi8pqMIiNjDyXiNSEF8kwciK6eQq/yyPsgsArHko=";
+
+  meta = with lib; {
+    description = "Git remote helper for the IPFS network using IPLD";
+    homepage = "https://github.com/ipfs-shipyard/git-remote-ipld";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gador ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79c2c964e137..6bb1dd7a983f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7150,6 +7150,8 @@ with pkgs;
 
   git-remote-gcrypt = callPackage ../applications/version-management/git-and-tools/git-remote-gcrypt { };
 
+  git-remote-ipld = callPackage ../applications/version-management/git-and-tools/git-remote-ipld { };
+
   git-remote-hg = callPackage ../applications/version-management/git-and-tools/git-remote-hg { };
 
   git-reparent = callPackage ../applications/version-management/git-and-tools/git-reparent { };
