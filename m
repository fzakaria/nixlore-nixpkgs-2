From: "asrar" <aszenz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update-pkg: Adds alloy 6
Date: Sun, 20 Mar 2022 09:19:26 +0000
Message-ID: <164950.patch.c7ea3fed8c3b@nixpkgs.nixlore.dev>
In-Reply-To: <164950@nixpkgs.nixlore.dev>
References: <164950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164950/commits/c7ea3fed8c3b2afe6218d04b6972b5781c42347e
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AlloyTools/org.alloytools.alloy/releases
---
 pkgs/development/tools/alloy/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index 1dade32ac64d..71cb6a40896f 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -67,6 +67,15 @@ in rec {
       url = "https://github.com/AlloyTools/org.alloytools.alloy/releases/download/v${version}/org.alloytools.alloy.dist.jar";
     };
   };
+  
+  alloy6 = let version = "6.0.0"; in generic {
+    major = "6";
+    inherit version;
+    src = fetchurl {
+      sha256 = "rA7mNxcu0DWkykMyfV4JwFmQqg0HOIcwjjD4jCRxNww=";
+      url = "https://github.com/AlloyTools/org.alloytools.alloy/releases/download/v${version}/org.alloytools.alloy.dist.jar";
+    };
+  };
 
-  alloy = alloy5;
+  alloy = alloy6;
 }
