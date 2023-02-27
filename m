From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-shell: fix build
Date: Mon, 27 Feb 2023 01:54:18 +0000
Message-ID: <218544.patch.31a7957dc280@nixpkgs.nixlore.dev>
In-Reply-To: <218544@nixpkgs.nixlore.dev>
References: <218544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218544/commits/31a7957dc28061dfe885347af7d9a75bcfb85ec2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38a80f7eff43..eb2ed621ed30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -839,11 +839,14 @@ with pkgs;
   mysql-shell = callPackage ../development/tools/mysql-shell {
     inherit (darwin) cctools developer_cmds DarwinTools;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
+    stdenv = gcc11Stdenv;
     antlr = antlr4_10;
     boost = boost177; # Configure checks for specific version.
     protobuf = protobuf3_19;
     icu =  icu69;
-    v8 = v8_8_x;
+    v8 = v8_8_x.override {
+      stdenv = gcc11Stdenv;
+    };
   };
 
   broadlink-cli = callPackage ../tools/misc/broadlink-cli {};
