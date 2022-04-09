From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scmpuff: remove unnecessary `platforms`
Date: Sat, 09 Apr 2022 09:35:10 +0000
Message-ID: <167974.patch.71e504ff2151@nixpkgs.nixlore.dev>
In-Reply-To: <167974@nixpkgs.nixlore.dev>
References: <167974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167974/commits/71e504ff21517889f334ffd3f027c2388a3ad44c
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #153464, for buildGoModule this should only be set if the package doesn't work with the default platforms.
---
 .../version-management/git-and-tools/scmpuff/default.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/scmpuff/default.nix b/pkgs/applications/version-management/git-and-tools/scmpuff/default.nix
index 9b16b07551c1..3396718edbc2 100644
--- a/pkgs/applications/version-management/git-and-tools/scmpuff/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/scmpuff/default.nix
@@ -25,6 +25,5 @@ buildGoModule rec {
     homepage = "https://github.com/mroth/scmpuff";
     license = licenses.mit;
     maintainers = with maintainers; [ cpcloud ];
-    platforms = concatLists (with platforms; [ linux darwin windows ]);
   };
 }
