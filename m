From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gut: init at 0.2.7
Date: Sat, 01 Apr 2023 19:25:05 +0000
Message-ID: <224267.patch.2c29a384ee25@nixpkgs.nixlore.dev>
In-Reply-To: <224267@nixpkgs.nixlore.dev>
References: <224267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224267/commits/2c29a384ee2521abf5a122b8c4991e4a30db4a28
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gut/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/version-management/gut/default.nix

diff --git a/pkgs/applications/version-management/gut/default.nix b/pkgs/applications/version-management/gut/default.nix
new file mode 100644
index 000000000000..934184658dca
--- /dev/null
+++ b/pkgs/applications/version-management/gut/default.nix
@@ -0,0 +1,33 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, nix-update-script
+}:
+
+buildGoModule rec {
+  pname = "gut";
+  version = "0.2.7";
+
+  src = fetchFromGitHub {
+    owner = "julien040";
+    repo = "gut";
+    rev = version;
+    sha256 = "sha256-qmp6QWmyharyTzUVXlX/oJZWbeyegX/u8/vzi/pTSaA=";
+  };
+
+  vendorSha256 = "sha256-E4jr+dskBdVXj/B5RW1AKyxxr+f/+ZW42OTO9XbCLuw=";
+
+  ldflags = [ "-s" "-w" "-X github.com/julien040/gut/src/telemetry.gutVersion=${version}" ];
+
+  # Checks if `/home` exists
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An easy-to-use git client for Windows, macOS, and Linux";
+    homepage = "https://github.com/slackhq/go-audit";
+    maintainers = [ lib.maintainers.paveloom ];
+    license = [ lib.licenses.mit ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a0e20576e73..3922e04e8527 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2045,6 +2045,8 @@ with pkgs;
 
   gst = callPackage ../applications/version-management/gst { };
 
+  gut = callPackage ../applications/version-management/gut { };
+
   hred = callPackage ../development/tools/hred { };
 
   hub = callPackage ../applications/version-management/hub { };
