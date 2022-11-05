From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nimraylib-now: init at 0.15.0
Date: Sat, 05 Nov 2022 11:33:06 +0000
Message-ID: <199681.patch.ccc841f2d31a@nixpkgs.nixlore.dev>
In-Reply-To: <199681@nixpkgs.nixlore.dev>
References: <199681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199681/commits/ccc841f2d31a7b0563c7277628081db56d82de8d
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/nimraylib-now/default.nix    | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/nim-packages.nix               |  2 ++
 3 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/nim-packages/nimraylib-now/default.nix

diff --git a/pkgs/development/nim-packages/nimraylib-now/default.nix b/pkgs/development/nim-packages/nimraylib-now/default.nix
new file mode 100644
index 000000000000..9610ac7afa66
--- /dev/null
+++ b/pkgs/development/nim-packages/nimraylib-now/default.nix
@@ -0,0 +1,20 @@
+{ lib, nimPackages, fetchFromGitHub }:
+
+nimPackages.buildNimPackage rec {
+  pname = "nimraylib-now";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "greenfork";
+    repo = "nimraylib_now";
+    rev = "v${version}";
+    sha256 = "sha256-18YiAzJ46dpD5JN+gH0MWKchZ5YLPBNcm9eVFnyy2Sw=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/greenfork/nimraylib_now";
+    description = "The Ultimate Raylib gaming library wrapper for Nim";
+    license = licenses.mit;
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7630b461e5c3..bd7c0f79dcd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14468,6 +14468,8 @@ with pkgs;
 
   nimlsp = callPackage ../development/tools/misc/nimlsp { };
 
+  nimraylib-now = callPackage ../development/nim-packages/nimraylib-now { };
+
   neko = callPackage ../development/compilers/neko { };
 
   nextpnr = callPackage ../development/compilers/nextpnr { };
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index a666177a92f1..3aeb23b85f79 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -71,6 +71,8 @@ lib.makeScope newScope (self:
     snappy =
       callPackage ../development/nim-packages/snappy { inherit (pkgs) snappy; };
 
+    nimraylib-now = callPackage ../development/nim-packages/nimraylib-now { };
+
     spry = callPackage ../development/nim-packages/spry { };
 
     spryvm = callPackage ../development/nim-packages/spryvm { };
