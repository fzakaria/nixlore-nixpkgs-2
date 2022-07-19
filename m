From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dive: fix build
Date: Tue, 19 Jul 2022 05:06:52 +0000
Message-ID: <182046.patch.cdd324d59bb0@nixpkgs.nixlore.dev>
In-Reply-To: <182046@nixpkgs.nixlore.dev>
References: <182046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182046/commits/cdd324d59bb0c5d9cff235b1baa9b7c5e20b7fb8
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dive doesn't build with go 1.18
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c8af61fe2f2..73b6113703a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15733,7 +15733,9 @@ with pkgs;
       binutils = binutils;
     };
 
-  dive = callPackage ../development/tools/dive { };
+  dive = callPackage ../development/tools/dive {
+    buildGoModule = buildGo117Module;
+  };
 
   doclifter = callPackage ../development/tools/misc/doclifter { };
 
