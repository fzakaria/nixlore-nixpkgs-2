From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arangodb_3_10: init
Date: Wed, 13 Sep 2023 20:00:01 +0000
Message-ID: <255012.patch.e69f3fd1df6a@nixpkgs.nixlore.dev>
In-Reply-To: <255012@nixpkgs.nixlore.dev>
References: <255012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255012/commits/e69f3fd1df6a817b0f0a365873019a6910780bff
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alias arangodb to suffixed attribute.

Fixes https://github.com/NixOS/nixpkgs/issues/254866
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 900277fc29fb..285f08f63d9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3223,7 +3223,9 @@ with pkgs;
 
   arandr = callPackage ../tools/X11/arandr { };
 
-  arangodb = callPackage ../servers/nosql/arangodb { };
+  arangodb_3_10 = callPackage ../servers/nosql/arangodb { };
+
+  arangodb = arangodb_3_10;
 
   arcanist = callPackage ../development/tools/misc/arcanist { php = php81; };
 
