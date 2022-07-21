From: "kraem" <ebrin.ronnie@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go_1_18_3: init
Date: Thu, 21 Jul 2022 10:35:55 +0000
Message-ID: <182327.patch.98090538cd73@nixpkgs.nixlore.dev>
In-Reply-To: <182327@nixpkgs.nixlore.dev>
References: <182327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182327/commits/98090538cd73b1898c566e897efc564e5c1bd3c3
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49772490ff0f..a63fe721c285 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13462,6 +13462,14 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) Security Foundation;
   };
 
+  go_1_18_3 = go_1_18.overrideAttrs (_: rec {
+    version = "1.18.3";
+    src = fetchurl {
+      url = "https://go.dev/dl/go${version}.src.tar.gz";
+      sha256 = "sha256-ABI4bdy7XzNQ5AfGeZI4EdvSg/zcQhckkxYUqELsvC0=";
+    };
+  });
+
   go = go_1_18;
 
   go-junit-report = callPackage ../development/tools/go-junit-report { };
@@ -21849,6 +21857,10 @@ with pkgs;
     go = buildPackages.go_1_18;
   };
 
+  buildGo1183Module = darwin.apple_sdk_11_0.callPackage ../development/go-modules/generic {
+    go = buildPackages.go_1_18_3;
+  };
+
   buildGoModule = buildGo118Module;
 
   go2nix = callPackage ../development/tools/go2nix { };
