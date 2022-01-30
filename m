From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad-autoscaler: fix removeReferencesTo with go_1_17
Date: Sun, 30 Jan 2022 21:12:16 +0000
Message-ID: <157450.patch.75b8dc61fa5d@nixpkgs.nixlore.dev>
In-Reply-To: <157450@nixpkgs.nixlore.dev>
References: <157450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157450/commits/75b8dc61fa5dc89bdbf3cfc36e951b1939c076f8
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should have been done in 0a9b1548668a92e32beb88e0291a6d9987fc299d
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 492e4c37f874..f9f651a5f1ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8123,6 +8123,7 @@ with pkgs;
   };
 
   nomad-autoscaler = callPackage ../applications/networking/cluster/nomad-autoscaler {
+    go = go_1_17;
     buildGoModule = buildGo117Module;
   };
 
