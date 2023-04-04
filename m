From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] license-scanner: init at 0.10.0
Date: Tue, 04 Apr 2023 13:18:22 +0000
Message-ID: <224651.patch.6dcb25a078b7@nixpkgs.nixlore.dev>
In-Reply-To: <224651@nixpkgs.nixlore.dev>
References: <224651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224651/commits/6dcb25a078b70db9e88f5e4ada8bdb1784d4bc20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/license-scanner/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/license-scanner/default.nix

diff --git a/pkgs/development/tools/license-scanner/default.nix b/pkgs/development/tools/license-scanner/default.nix
new file mode 100644
index 000000000000..b859f60782ca
--- /dev/null
+++ b/pkgs/development/tools/license-scanner/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "license-scanner";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "CycloneDX";
+    repo = "license-scanner";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-X7omSecbb85dtxPJtgdjLLgJQRJ7dh12DGwzIG0tYcE=";
+  };
+
+  vendorHash = "sha256-7xa2tdCDCXkOZCLL8YPtO7i1VqD61Mow7un0690I8mM=";
+
+  meta = with lib; {
+    description = "Utility that provides an API and CLI to identify licenses and legal terms";
+    homepage = "https://github.com/CycloneDX/license-scanner";
+    changelog = "https://github.com/CycloneDX/license-scanner/blob/${version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75d50998b930..88fbbda03904 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18015,6 +18015,8 @@ with pkgs;
 
   license_finder = callPackage ../development/tools/license_finder { };
 
+  license-scanner = callPackage ../development/tools/license-scanner { };
+
   Literate = callPackage ../development/tools/literate-programming/Literate { };
 
   md-tangle = callPackage ../development/tools/literate-programming/md-tangle { };
