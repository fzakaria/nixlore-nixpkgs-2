From: "QJoly" <quentinjoly@thoughtless.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aiac: Init at 2.2.0
Date: Thu, 20 Apr 2023 09:32:56 +0000
Message-ID: <227228.patch.29f8a52d9fa9@nixpkgs.nixlore.dev>
In-Reply-To: <227228@nixpkgs.nixlore.dev>
References: <227228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227228/commits/29f8a52d9fa98dcb7ca9a633f4e57af23e77d3db
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove doCheck=true;
---
 .../networking/cluster/aiac/default.nix       | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/aiac/default.nix

diff --git a/pkgs/applications/networking/cluster/aiac/default.nix b/pkgs/applications/networking/cluster/aiac/default.nix
new file mode 100644
index 000000000000..578eb0bca0d1
--- /dev/null
+++ b/pkgs/applications/networking/cluster/aiac/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "aiac";
+  version = "2.2.0";
+  excludedPackages = [".ci"];
+
+  src = fetchFromGitHub {
+    owner = "gofireflyio";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Ju2LoCDY4lQaiJ3OSkt01SaOqVLrDGiTAwxxRnbnz/0=";
+  };
+
+  vendorHash = "sha256-UaC3Ez/i+kPQGOJYtCRtaD2pn3kVZPTaoCcNG7LiFbY=";
+  ldflags = [ "-s" "-w" "-X github.com/gofireflyio/aiac/v3/libaiac.Version=v${version}" ];
+
+  meta = with lib; {
+    description = ''Artificial Intelligence Infrastructure-as-Code Generator.'';
+    homepage = "https://github.com/gofireflyio/aiac/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ qjoly ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d0a2fae172..db1480dafebb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38211,6 +38211,8 @@ with pkgs;
 
   atmos = callPackage ../applications/networking/cluster/atmos { };
 
+  aiac = callPackage ../applications/networking/cluster/aiac { };
+
   fn-cli = callPackage ../applications/networking/cluster/fn-cli { };
 
   areca = callPackage ../applications/backup/areca {
