From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stc-cli: init at 1.4
Date: Wed, 05 Apr 2023 08:39:30 +0000
Message-ID: <224792.patch.d384201cb94d@nixpkgs.nixlore.dev>
In-Reply-To: <224792@nixpkgs.nixlore.dev>
References: <224792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224792/commits/d384201cb94d570153f6e470bbf143c5345b6632
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/stc-cli/default.nix            | 23 +++++++++++++++++++
 .../networking/syncthing-cli/default.nix      | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 24 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/applications/networking/stc-cli/default.nix
 delete mode 100644 pkgs/applications/networking/syncthing-cli/default.nix

diff --git a/pkgs/applications/networking/stc-cli/default.nix b/pkgs/applications/networking/stc-cli/default.nix
new file mode 100644
index 000000000000..85dadfee73a2
--- /dev/null
+++ b/pkgs/applications/networking/stc-cli/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "stc";
+  version = "1.4";
+
+  src = fetchFromGitHub {
+    owner = "tenox7";
+    repo = pname;
+    rev = "${version}";
+    sha256 = "sha256-g1zn/CBpLv0oNhp32njeNhhli8aTCECgh92+zn5v+4U=";
+  };
+
+  vendorSha256 = "sha256-0OsxCGCJT5k5bHXNSIL6QiJXj72bzYCZiI03gvHQuR8=";
+
+  meta = with lib; {
+    description = "Syncthing CLI Tool";
+    homepage = "https://github.com/tenox7/stc";
+    changelog = "https://github.com/tenox7/stc/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/applications/networking/syncthing-cli/default.nix b/pkgs/applications/networking/syncthing-cli/default.nix
deleted file mode 100644
index 85dadfee73a2..000000000000
--- a/pkgs/applications/networking/syncthing-cli/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "stc";
-  version = "1.4";
-
-  src = fetchFromGitHub {
-    owner = "tenox7";
-    repo = pname;
-    rev = "${version}";
-    sha256 = "sha256-g1zn/CBpLv0oNhp32njeNhhli8aTCECgh92+zn5v+4U=";
-  };
-
-  vendorSha256 = "sha256-0OsxCGCJT5k5bHXNSIL6QiJXj72bzYCZiI03gvHQuR8=";
-
-  meta = with lib; {
-    description = "Syncthing CLI Tool";
-    homepage = "https://github.com/tenox7/stc";
-    changelog = "https://github.com/tenox7/stc/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13993771bc6c..cca7ffd1ac1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33811,7 +33811,7 @@ with pkgs;
     syncthing-discovery
     syncthing-relay;
 
-  syncthing-cli = callPackage ../applications/networking/syncthing-cli { };
+  stc-cli = callPackage ../applications/networking/stc-cli { };
 
   syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
 
