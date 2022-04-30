From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] BCHD: init at 0.18.1
Date: Sat, 30 Apr 2022 13:17:19 +0000
Message-ID: <171026.patch.2b13878dac64@nixpkgs.nixlore.dev>
In-Reply-To: <171026@nixpkgs.nixlore.dev>
References: <171026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171026/commits/2b13878dac64116a9442eef52d8915cc80a761de
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added test comment

Apply suggestions from code review

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../applications/blockchains/bchd/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/blockchains/bchd/default.nix

diff --git a/pkgs/applications/blockchains/bchd/default.nix b/pkgs/applications/blockchains/bchd/default.nix
new file mode 100644
index 000000000000..f8762fc018b1
--- /dev/null
+++ b/pkgs/applications/blockchains/bchd/default.nix
@@ -0,0 +1,25 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "bchd";
+  version = "0.18.1";
+
+  src = fetchFromGitHub {
+    owner = "gcash";
+    repo = "bchd";
+    rev = "v${version}";
+    sha256 = "012alma773y8vkzplx4flh9zf0bkb8ia69phlfq4l97mbapcq213";
+  };
+
+  vendorSha256 = "047xpbykw2m0fgyiys4kynfxd18byyj92g6fbvfhbqayyjg8gkah";
+
+  # Tests are disabled because they try to write files to absolute paths. (/var/...)
+  doCheck = false;
+
+  meta = with lib; {
+    description = "An alternative full node bitcoin cash implementation written in Go (golang)";
+    homepage = "https://bchd.cash";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ilyakooo0 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5aca0f5950a7..da31cc2fad89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30966,6 +30966,8 @@ with pkgs;
 
   balanceofsatoshis = nodePackages.balanceofsatoshis;
 
+  bchd = callPackage ../applications/blockchains/bchd { };
+
   bitcoin  = libsForQt5.callPackage ../applications/blockchains/bitcoin {
     boost = boost17x;
     miniupnpc = miniupnpc_2;
