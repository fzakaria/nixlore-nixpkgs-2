From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed: init at 1.2.0
Date: Thu, 11 Aug 2022 15:57:58 +0000
Message-ID: <186118.patch.36cbcf400172@nixpkgs.nixlore.dev>
In-Reply-To: <186118@nixpkgs.nixlore.dev>
References: <186118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186118/commits/36cbcf4001726eb66b4da08549a3d2793ae55c06
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zed/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/zed/default.nix

diff --git a/pkgs/development/tools/zed/default.nix b/pkgs/development/tools/zed/default.nix
new file mode 100644
index 000000000000..743adb561533
--- /dev/null
+++ b/pkgs/development/tools/zed/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "zed";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "brimdata";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-BK4LB37jr/9O0sjYgFtnEkbFqTsp/1+hcmCNMFDPiPM=";
+  };
+
+  vendorSha256 = "sha256-oAkQRUaEP/RNjpDH4U8XFVokf7KiLk0OWMX+U7qny70=";
+
+  subPackages = [ "cmd/zed" "cmd/zq" ];
+
+  meta = with lib; {
+    description = "A novel data lake based on super-structured data";
+    homepage = "https://github.com/brimdata/zed";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 359aff33b8ae..c68c341316d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12367,6 +12367,8 @@ with pkgs;
 
   zdelta = callPackage ../tools/compression/zdelta { };
 
+  zed = callPackage ../development/tools/zed { };
+
   zellij = callPackage ../tools/misc/zellij {
     inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation;
   };
