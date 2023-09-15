From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea: migrate to by-name
Date: Fri, 15 Sep 2023 06:58:26 +0000
Message-ID: <255236.patch.398213b7206e@nixpkgs.nixlore.dev>
In-Reply-To: <255236@nixpkgs.nixlore.dev>
References: <255236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255236/commits/398213b7206e0c0a82ecd4e81f0d374a8b0d2cc0
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tea/package.nix | 23 +++++++++++++++++++++++
 pkgs/tools/misc/tea/default.nix | 23 -----------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/te/tea/package.nix
 delete mode 100644 pkgs/tools/misc/tea/default.nix

diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
new file mode 100644
index 000000000000..13bd0f8f2b3f
--- /dev/null
+++ b/pkgs/by-name/te/tea/package.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitea }:
+
+buildGoModule rec {
+  pname = "tea";
+  version = "0.9.2";
+
+  src = fetchFromGitea {
+    domain = "gitea.com";
+    owner = "gitea";
+    repo = "tea";
+    rev = "v${version}";
+    sha256 = "sha256-sZfg8+LIu1Ejvmr/o4X3EOz3fv+RvLhrGRf2yy+6t8c=";
+  };
+
+  vendorHash = "sha256-nb0lQEAaIYlGpodFQLhMk/24DmTgg5K3zQ4s/XY+Z1w=";
+
+  meta = with lib; {
+    description = "Gitea official CLI client";
+    homepage    = "https://gitea.com/gitea/tea";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ j4m3s techknowlogick ];
+  };
+}
diff --git a/pkgs/tools/misc/tea/default.nix b/pkgs/tools/misc/tea/default.nix
deleted file mode 100644
index 13bd0f8f2b3f..000000000000
--- a/pkgs/tools/misc/tea/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildGoModule, fetchFromGitea }:
-
-buildGoModule rec {
-  pname = "tea";
-  version = "0.9.2";
-
-  src = fetchFromGitea {
-    domain = "gitea.com";
-    owner = "gitea";
-    repo = "tea";
-    rev = "v${version}";
-    sha256 = "sha256-sZfg8+LIu1Ejvmr/o4X3EOz3fv+RvLhrGRf2yy+6t8c=";
-  };
-
-  vendorHash = "sha256-nb0lQEAaIYlGpodFQLhMk/24DmTgg5K3zQ4s/XY+Z1w=";
-
-  meta = with lib; {
-    description = "Gitea official CLI client";
-    homepage    = "https://gitea.com/gitea/tea";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ j4m3s techknowlogick ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 686ba1153771..6e8076c1e9fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13751,8 +13751,6 @@ with pkgs;
 
   tdns-cli = callPackage ../tools/networking/tdns-cli { };
 
-  tea = callPackage ../tools/misc/tea { };
-
   teavpn2 = callPackage ../tools/networking/teavpn2 { };
 
   inherit (nodePackages) teck-programmer;
