From: "Hunter Jones" <hjones2199@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] indilib: inherit meta information from base library in symlink env
Date: Tue, 30 Mar 2021 21:05:45 +0000
Message-ID: <118111.patch.e22c73504e91@nixpkgs.nixlore.dev>
In-Reply-To: <118111@nixpkgs.nixlore.dev>
References: <118111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118111/commits/e22c73504e9165ec64b5407aed89ac50e5dd4f78
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/indilib/indi-with-drivers.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
index b34abfd95c1f..27ac86ddbadf 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
@@ -6,4 +6,5 @@ buildEnv {
     indilib
   ]
   ++ extraDrivers;
+  inherit (indilib) meta;
 }
