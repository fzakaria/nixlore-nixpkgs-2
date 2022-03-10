From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] haxePackages.discord_rpc: init at unstable-2021-03-26
Date: Thu, 10 Mar 2022 17:34:17 +0000
Message-ID: <163583.patch.63d483a1f063@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/63d483a1f0631c89eed5b2d0f1625cf269d732d2
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 3ac70867dbdf..692273404e51 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -193,6 +193,22 @@ in
     };
   };
 
+  discord_rpc = buildHaxeLib {
+    libname = "discord_rpc";
+    version = "unstable-2021-03-26";
+    src = fetchFromGitHub {
+      owner = "Aidan63";
+      repo = "linc_discord-rpc";
+      rev = "2d83fa863ef0c1eace5f1cf67c3ac315d1a3a8a5";
+      fetchSubmodules = true;
+      sha256 = "0w3f9772ypqil348dq8xvhh5g1z5dii5rrwlmmvcdr2gs2c28c7k";
+    };
+    meta = with lib; {
+      license = licenses.mit;
+      description = "Native bindings for discord-rpc";
+    };
+  };
+
   polymod = buildHaxeLib {
     libname = "polymod";
     version = "1.5.2";
