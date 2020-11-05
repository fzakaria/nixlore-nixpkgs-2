From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixUnstable: Apply NixOS/nix#4264
Date: Thu, 05 Nov 2020 14:28:59 +0000
Message-ID: <102932.patch.40b277fec760@nixpkgs.nixlore.dev>
In-Reply-To: <102932@nixpkgs.nixlore.dev>
References: <102932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102932/commits/40b277fec7602dfa853436f4779131831caa0ed6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index f66817c79813..0c38f8c3ef64 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -216,6 +216,11 @@ in rec {
         url = "https://github.com/hercules-ci/nix/commit/f9e9839bce403f99734682a1eb3e98b14fef7c17.patch";
         sha256 = "0fwkagky9bqx0yvfj7syb6ksk35k9508cvidwwxr60x0jv2zj45b";
       })
+      # BoehmGCStackAllocator: ignore stack protection page https://github.com/NixOS/nix/pull/4264
+      (fetchpatch {
+        url = "https://github.com/hercules-ci/nix/commit/bc8eb384e7dd192f1ae91e929f5c9fa249502a2c.patch";
+        sha256 = "144ya6vf4brl4bb2bjbvihrcqr9fiwf8pvylgz2zlhbi6q710zq7";
+      })
     ]; }));
 
   nixFlakes = nixUnstable;
