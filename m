From: "Daniel Perry" <dperry@danieltperry.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] unshield: add darwin to platforms
Date: Sun, 12 Mar 2023 00:04:38 +0000
Message-ID: <220750.patch.9618fea44dcc@nixpkgs.nixlore.dev>
In-Reply-To: <220750@nixpkgs.nixlore.dev>
References: <220750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220750/commits/9618fea44dccddd15ecc4821e1171c7a1ae407cd
X-GitHub-Login: Netruk44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Required for Darwin build support for OpenMW. Unshield is a required package.

No changes were required to build on Darwin.
---
 pkgs/tools/archivers/unshield/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/unshield/default.nix b/pkgs/tools/archivers/unshield/default.nix
index 17d4e7854381..b3d023df59b7 100644
--- a/pkgs/tools/archivers/unshield/default.nix
+++ b/pkgs/tools/archivers/unshield/default.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     description = "Tool and library to extract CAB files from InstallShield installers";
     homepage = "https://github.com/twogood/unshield";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
