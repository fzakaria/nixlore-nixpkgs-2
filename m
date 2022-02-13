From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitmux: init at 0.7.6
Date: Sun, 13 Feb 2022 18:11:34 +0000
Message-ID: <159872.patch.bc83c2c57a71@nixpkgs.nixlore.dev>
In-Reply-To: <159872@nixpkgs.nixlore.dev>
References: <159872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159872/commits/bc83c2c57a71cbd6a44618ac0d939b647665adbe
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitmux/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/version-management/gitmux/default.nix

diff --git a/pkgs/applications/version-management/gitmux/default.nix b/pkgs/applications/version-management/gitmux/default.nix
new file mode 100644
index 000000000000..c8551e767038
--- /dev/null
+++ b/pkgs/applications/version-management/gitmux/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+with lib;
+
+buildGoModule rec {
+  pname = "gitmux";
+  version = "0.7.6";
+
+  src = fetchFromGitHub {
+    owner = "arl";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-y4G+uYT+7N/bGUDOPkMgy1amD6oBIgGQyhSAEb1kCQs";
+  };
+
+  vendorSha256 = "sha256-znoONkvLYBgH44MiyR7bZwvf7htNSTCAMfWT52gDO4Q=";
+
+  ldflags = [ "-X main.version=${version}" ];
+
+  proxyVendor = true;
+
+  doCheck = false;
+
+  meta = {
+    description = "Gitmux shows git status in your tmux status bar";
+    homepage = "https://github.com/arl/gitmux";
+    license = licenses.mit;
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5598d98409d5..5d81a34dba0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5926,6 +5926,8 @@ with pkgs;
 
   gitea = callPackage ../applications/version-management/gitea { };
 
+  gitmux = callPackage ../applications/version-management/gitmux { };
+
   gokart = callPackage ../development/tools/gokart { };
 
   gl2ps = callPackage ../development/libraries/gl2ps { };
