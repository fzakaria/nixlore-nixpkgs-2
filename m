From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixUnstable: Add patch from NixOS/nix#4264
Date: Thu, 05 Nov 2020 14:29:00 +0000
Message-ID: <102932.patch.c9e9b3b00796@nixpkgs.nixlore.dev>
In-Reply-To: <102932@nixpkgs.nixlore.dev>
References: <102932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102932/commits/c9e9b3b00796d5cd164388708f9eff65138e3165
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 0c38f8c3ef64..3593a4b6ab6c 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -221,6 +221,11 @@ in rec {
         url = "https://github.com/hercules-ci/nix/commit/bc8eb384e7dd192f1ae91e929f5c9fa249502a2c.patch";
         sha256 = "144ya6vf4brl4bb2bjbvihrcqr9fiwf8pvylgz2zlhbi6q710zq7";
       })
+      # BoehmGCStackAllocator: disable GC with coroutines https://github.com/NixOS/nix/pull/4264
+      (fetchpatch {
+        url = "https://github.com/hercules-ci/nix/commit/ced7f31ac252ebbeb8610dcb329ee09e84aca8aa.patch";
+        sha256 = "0pfhbqvlyr54fygnan0iyzcpxga4j3sdp65khqbn1vbvlk2smjvp";
+      })
     ]; }));
 
   nixFlakes = nixUnstable;
