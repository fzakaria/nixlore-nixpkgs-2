From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmaster: init at 1.0.0
Date: Sat, 26 Nov 2022 10:33:39 +0000
Message-ID: <203020.patch.cab38be5a2a8@nixpkgs.nixlore.dev>
In-Reply-To: <203020@nixpkgs.nixlore.dev>
References: <203020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203020/commits/cab38be5a2a83803883a1a25af14e8a6dfac8b31
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #174194
---
 .../networking/portmaster/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/networking/portmaster/default.nix

diff --git a/pkgs/applications/networking/portmaster/default.nix b/pkgs/applications/networking/portmaster/default.nix
new file mode 100644
index 000000000000..07fa8f1b1d62
--- /dev/null
+++ b/pkgs/applications/networking/portmaster/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "portmaster";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "safing";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Uw4sc6zxEkQGznjrtKnBM4Xq6segj1cjHRwAHkRLYcs=";
+  };
+
+  vendorHash = "sha256-RQSArURloe8mVud5t1lgzYX8HePEloq1lKxZxQrl4C0=";
+
+  # integration tests require root access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A free and open-source application firewall that does the heavy lifting for you";
+    homepage = "https://safing.io";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ urandom ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1623a08256a3..c6de464c1314 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29647,6 +29647,8 @@ with pkgs;
 
   popura = callPackage ../tools/networking/popura {};
 
+  portmaster = callPackage ../applications/networking/portmaster {};
+
   shepherd = nodePackages."@nerdwallet/shepherd";
 
   skate = callPackage ../applications/misc/skate { };
