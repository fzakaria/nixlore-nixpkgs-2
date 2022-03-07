From: "Levi Wright" <levi.wright@steama.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: Fix uclibc float-abi being flipped
Date: Mon, 07 Mar 2022 17:09:15 +0000
Message-ID: <163178.patch.752a8c516dd4@nixpkgs.nixlore.dev>
In-Reply-To: <163178@nixpkgs.nixlore.dev>
References: <163178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163178/commits/752a8c516dd4a92757377ce3f670048095dc5a3d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uclibceabihf and uclibceabi's float hardness was flipped, which causes many headaches
---
 lib/systems/parse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 8a88d8cfbe87..f0e87c30e473 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -364,8 +364,8 @@ rec {
     musleabihf   = { float = "hard"; };
     musl         = {};
 
-    uclibceabihf = { float = "soft"; };
-    uclibceabi   = { float = "hard"; };
+    uclibceabi   = { float = "soft"; };
+    uclibceabihf = { float = "hard"; };
     uclibc       = {};
 
     unknown = {};
