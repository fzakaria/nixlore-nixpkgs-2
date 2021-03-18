From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] haxePackages.discord_rpc: init at unstable-2021-03-26
Date: Thu, 18 Mar 2021 23:45:02 +0000
Message-ID: <116800.patch.12da9367a017@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/12da9367a0170651c6c9bb3feaea4ae668b6093c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 0999c083ae77..9ba9c2f68abd 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -203,5 +203,21 @@ let
       };
     };
 
+    discord_rpc = buildHaxeLib {
+      libname = "discord_rpc";
+      version = "unstable-2021-03-26";
+      src = fetchFromGitHub {
+        owner = "Aidan63";
+        repo = "linc_discord-rpc";
+        rev = "2d83fa863ef0c1eace5f1cf67c3ac315d1a3a8a5";
+        fetchSubmodules = true;
+        sha256 = "0w3f9772ypqil348dq8xvhh5g1z5dii5rrwlmmvcdr2gs2c28c7k";
+      };
+      meta = with lib; {
+        license = licenses.mit;
+        description = "Native bindings for discord-rpc";
+      };
+    };
+
   };
 in self
