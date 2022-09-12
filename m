From: "The Hedgehog" <me@thehedgehog.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker-plugin-git: init at 1.4.0
Date: Mon, 12 Sep 2022 12:26:39 +0000
Message-ID: <190927.patch.a1f8489fe32c@nixpkgs.nixlore.dev>
In-Reply-To: <190927@nixpkgs.nixlore.dev>
References: <190927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190927/commits/a1f8489fe32ce041a62dda023014349fab61cb7c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../woodpecker/common.nix                     |  2 +-
 .../woodpecker/plugin-git.nix                 | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/plugin-git.nix

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 932fa934b1bc..6e3bde0aa5bb 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -31,6 +31,6 @@ in
   meta = with lib; {
     homepage = "https://woodpecker-ci.org/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ambroisie ];
+    maintainers = with maintainers; [ ambroisie thehedgeh0g ];
   };
 }
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/plugin-git.nix b/pkgs/development/tools/continuous-integration/woodpecker/plugin-git.nix
new file mode 100644
index 000000000000..e4a5746a015e
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/plugin-git.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+buildGoModule rec {
+  pname = "woodpecker-plugin-git";
+  version = "1.4.0";
+  CGO_ENABLED = "0";
+
+  src = fetchFromGitHub {
+    owner = "woodpecker-ci";
+    repo = "plugin-git";
+    rev = "v${version}";
+    sha256 = "sha256-yKPWzHk7kbdFuRS+oO9iKFQUQbD1gJuaMAFVcL5elDM=";
+  };
+
+  vendorSha256 = "oIGYARXDVcFBxoapMGZMvcCYIc7LHHQIEhugDxRZeU4=";
+
+  # Checks fail because they require network access.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Woodpecker plugin for cloning Git repositories.";
+    homepage = "https://woodpecker-ci.org/";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [thehedgeh0g];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df1528961255..060a8ddc8164 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12124,6 +12124,8 @@ with pkgs;
 
   woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker/cli.nix { };
 
+  woodpecker-plugin-git = callPackage ../development/tools/continuous-integration/woodpecker/plugin-git.nix { };
+
   woodpecker-server = callPackage ../development/tools/continuous-integration/woodpecker/server.nix {
     woodpecker-frontend = callPackage ../development/tools/continuous-integration/woodpecker/frontend.nix { };
   };
