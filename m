From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pktd: init at 1.4.0
Date: Sat, 23 Oct 2021 11:55:53 +0000
Message-ID: <142653.patch.c3c907cd333e@nixpkgs.nixlore.dev>
In-Reply-To: <142653@nixpkgs.nixlore.dev>
References: <142653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142653/commits/c3c907cd333ec0f7ac4ee40973f7cc67c101082e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pkt.cash/
---
 .../applications/blockchains/pktd/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/blockchains/pktd/default.nix

diff --git a/pkgs/applications/blockchains/pktd/default.nix b/pkgs/applications/blockchains/pktd/default.nix
new file mode 100644
index 000000000000..0b697dac3f76
--- /dev/null
+++ b/pkgs/applications/blockchains/pktd/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "pktd";
+  version = "1.4.0";
+
+  # goPackagePath = "github.com/jpmorganchase/quorum";
+
+  src = fetchFromGitHub {
+    owner = "pkt-cash";
+    repo = pname;
+    rev = "pktd-v${version}";
+    sha256 = "sha256-6tlRPxTgwSE4aUQx1ehd7DgM0pWHwkFibXZHhCcTxlI=";
+  };
+
+  vendorSha256 = "sha256-Hbn7C74L6WEJS9OIcAeJD+VK/GfvGEO33cUK1yvDyZA=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "PKT full node and wallet";
+    homepage = "https://pkt.cash/";
+    license = licenses.isc;
+    maintainers = with maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a85d84501faf..1680647d4b7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29441,6 +29441,8 @@ with pkgs;
 
   nbxplorer = callPackage ../applications/blockchains/nbxplorer { };
 
+  pktd = callPackage ../applications/blockchains/pktd { };
+
   pivx = libsForQt5.callPackage ../applications/blockchains/pivx { withGui = true; };
   pivxd = callPackage ../applications/blockchains/pivx {
     withGui = false;
