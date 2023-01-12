From: "Ross Light" <ross@zombiezen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2l: init at 1.3.0
Date: Thu, 12 Jan 2023 22:34:12 +0000
Message-ID: <210442.patch.a9fe3a8a6fc1@nixpkgs.nixlore.dev>
In-Reply-To: <210442@nixpkgs.nixlore.dev>
References: <210442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210442/commits/a9fe3a8a6fc1991a1ecd322d209653405b4e2770
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/oauth2l/default.nix | 24 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/networking/oauth2l/default.nix

diff --git a/pkgs/tools/networking/oauth2l/default.nix b/pkgs/tools/networking/oauth2l/default.nix
new file mode 100644
index 000000000000..8e4e95cf9198
--- /dev/null
+++ b/pkgs/tools/networking/oauth2l/default.nix
@@ -0,0 +1,24 @@
+{ lib , buildGoModule , fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "oauth2l";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "oauth2l";
+    rev = "v${version}";
+    hash = "sha256-bL1bys/CBo/P9VfWc/FB8JHW/aBwC521V8DB1sFBIAA=";
+  };
+
+  subPackages = [ "." ];
+  ldflags = [ "-s" "-w" ];
+  vendorHash = null;
+
+  meta = with lib; {
+    description = "A simple CLI for interacting with Google API authentication";
+    homepage = "https://github.com/google/oauth2l";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ zombiezen ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53440963b784..e820ea81094b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9070,6 +9070,8 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
+  oauth2l = callPackage ../tools/networking/oauth2l { };
+
   openipmi = callPackage ../tools/system/openipmi { };
 
   ox = callPackage ../applications/editors/ox { };
