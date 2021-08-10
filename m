From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroadPackages.zeroad-unwrapped: make it build on Hydra
Date: Tue, 10 Aug 2021 14:03:40 +0000
Message-ID: <133385.patch.fe4ca0eaa284@nixpkgs.nixlore.dev>
In-Reply-To: <133385@nixpkgs.nixlore.dev>
References: <133385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133385/commits/fe4ca0eaa2846c23cbb58596f0a40cff15e214fc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time for real, I hope.  I'm sorry for my incomplete advice;
the explicit `dontRecurseIntoAttrs` confused me about what's the default
behavior in here.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0561128057..4e979697548e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30025,9 +30025,9 @@ with pkgs;
 
   keen4 = callPackage ../games/keen4 { };
 
-  zeroadPackages = callPackage ../games/0ad {
+  zeroadPackages = recurseIntoAttrs (callPackage ../games/0ad {
     wxGTK = wxGTK31;
-  };
+  });
 
   zeroad = zeroadPackages.zeroad;
 
