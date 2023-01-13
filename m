From: "joan puteri" <joanathie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gaiad package to support cosmos network interactions
Date: Fri, 13 Jan 2023 06:59:51 +0000
Message-ID: <210491.patch.fe24c2eaefe4@nixpkgs.nixlore.dev>
In-Reply-To: <210491@nixpkgs.nixlore.dev>
References: <210491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210491/commits/fe24c2eaefe4af28bbde724f44a4cda1168651bc
X-GitHub-Login: jovalie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../blockchains/gaiad/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/blockchains/gaiad/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 99f620877b05..18be94f20824 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7034,6 +7034,12 @@
     githubId = 15893072;
     name = "Josh van Leeuwen";
   };
+  jovalie = {
+    email = "jovalie@proton.me";
+    github = "jovalie";
+    githubId = 18274535;
+    name = "Joan Puteri Zheng";
+  };
   jpas = {
     name = "Jarrod Pas";
     email = "jarrod@jarrodpas.com";
diff --git a/pkgs/applications/blockchains/gaiad/default.nix b/pkgs/applications/blockchains/gaiad/default.nix
new file mode 100644
index 000000000000..55b0bd2cd98c
--- /dev/null
+++ b/pkgs/applications/blockchains/gaiad/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, buildGoModule, fetchzip, nixosTests }:
+
+let
+  bins = [
+    "gaiad"
+  ];
+
+in
+buildGoModule rec {
+  pname = "gaia";
+  version = "7.1.0";
+
+  src = fetchzip {
+    url = "https://github.com/cosmos/${pname}/archive/refs/tags/v${version}.zip";
+    sha256 = "sha256-hsDqDASwTPIb1BGOqa9nu4C5Y5q3hBoXYhkAFY7B9Cs=";
+  };
+
+  vendorSha256 = "sha256-bNeSSZ1n1fEvO9ITGGJzsc+S2QE7EoB703mPHzrEqAg=";
+
+  doCheck = false;
+
+  enableParallelBuilding = true;
+
+  outputs = [ "out" ];
+
+  meta = with lib; {
+    description = "Stargate Cosmos Hub App";
+    longDescription = "The Gaia Daemon (`sgaiad`) enables you to interact with the Cosmos Hub, the first of an exploding number of interconnected blockchains that comprise the Cosmos Network.";
+    homepage    = "https://hub.cosmos.network";
+    license     = licenses.asl20;
+    maintainers = with maintainers; [ jovalie ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff64d0a9979b..a226fc1711ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19396,6 +19396,8 @@ with pkgs;
 
   funambol = callPackage ../development/libraries/funambol { };
 
+  gaiad = callPackage ../applications/blockchains/gaiad { } ; 
+
   galer = callPackage ../tools/security/galer { };
 
   gallia = callPackage ../tools/security/gallia { };
