From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra-cpp-driver: pass libuv root directory
Date: Thu, 18 May 2023 18:50:49 +0000
Message-ID: <232683.patch.183ec351254e@nixpkgs.nixlore.dev>
In-Reply-To: <232683@nixpkgs.nixlore.dev>
References: <232683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232683/commits/183ec351254eb50976a863f159163976a432f742
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously cassandra-cpp-driver's FindLibuv.cmake wasn't able to find
our libuv.

Just pass its root directory manually using a cmake flag.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/libraries/cassandra-cpp-driver/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
index fb31f1e50abb..f5f1415e022e 100644
--- a/pkgs/development/libraries/cassandra-cpp-driver/default.nix
+++ b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
@@ -20,7 +20,10 @@
     cmakeFlags = lib.attrsets.mapAttrsToList
       (name: value: "-DCASS_BUILD_${name}:BOOL=${if value then "ON" else "OFF"}") {
         EXAMPLES = examples;
-      };
+      }
+    ++ [
+      "-DLIBUV_ROOT_DIR=${libuv.dev}"
+    ];
 
     meta = with lib; {
       description = "DataStax CPP cassandra driver";
