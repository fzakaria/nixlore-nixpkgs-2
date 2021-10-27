From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] multimc: don't re-distribute package
Date: Wed, 27 Oct 2021 19:06:33 +0000
Message-ID: <143212.patch.28188b0b4278@nixpkgs.nixlore.dev>
In-Reply-To: <143212@nixpkgs.nixlore.dev>
References: <143212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143212/commits/28188b0b4278babff90a8fdc2480d377fd099bda
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes NixOS#131983

(cherry picked from commit 8dfddb341ebaf718904722692dbbcd1d5d9d5e12)
---
 pkgs/games/multimc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index 7ccafd2b8600..8e72b9588561 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -44,6 +44,9 @@ in mkDerivation rec {
     '';
     platforms = platforms.linux;
     license = licenses.asl20;
+    # upstream don't want us to re-distribute this application:
+    # https://github.com/NixOS/nixpkgs/issues/131983
+    hydraPlatforms = [];
     maintainers = with maintainers; [ cleverca22 starcraft66 ];
   };
 }
