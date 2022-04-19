From: "Congee" <congeec@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam-reattach: init at 1.2
Date: Tue, 19 Apr 2022 23:32:31 +0000
Message-ID: <169373.patch.175015739f25@nixpkgs.nixlore.dev>
In-Reply-To: <169373@nixpkgs.nixlore.dev>
References: <169373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169373/commits/175015739f252f368cb0952b6fb61df628f903ae
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/pam-reattach/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/pam-reattach/default.nix

diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
new file mode 100644
index 000000000000..d6bcf8e77e48
--- /dev/null
+++ b/pkgs/os-specific/darwin/pam-reattach/default.nix
@@ -0,0 +1,31 @@
+{ fetchgit, stdenv, lib, darwin, cmake, ... }:
+
+stdenv.mkDerivation rec {
+  name = "pam-reattach";
+  version = "1.2";
+
+  src = fetchgit {
+    url = "https://github.com/fabianishere/pam_reattach";
+    rev = "24d5be4fbd27df4a3792511978fb37e0649d3527";
+    sha256 = "sha256-MhOy2GcvLGfrWM7xE5N9zD5Q7pYhiMdFPlBbfsF8HyY=";
+  };
+
+  buildInputs = [ cmake ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.MacOSX-SDK ;
+
+  configurePhase = ''
+    CMAKE_LIBRARY_PATH "${darwin.apple_sdk.MacOSX-SDK}/usr/lib" cmake \
+      -DCMAKE_INSTALL_PREFIX=$out \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DENABLE_PAM=true \
+      -DENABLE_CLI=true \
+      .
+  '';
+
+  meta = with lib; {
+    description = "Reattach to the user's GUI session on macOS during authentication (for Touch ID support in tmux)";
+    homepage = "https://github.com/fabianishere/pam_reattach";
+    licenses = licenses.mit;
+    maintainers = with maintainers; [ congee ];
+    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84bbec974b6c..9498666c234f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9060,6 +9060,8 @@ with pkgs;
 
   pamtester = callPackage ../tools/security/pamtester { };
 
+  pam-reattach = callPackage ../os-specific/darwin/pam-reattach {};
+
   pantheon-tweaks = callPackage ../desktops/pantheon/third-party/pantheon-tweaks { };
 
   paperless-ngx = callPackage ../applications/office/paperless-ngx { };
