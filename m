From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mucommander: unbreak on darwin
Date: Fri, 27 Aug 2021 21:30:09 +0000
Message-ID: <135961.patch.08b86004a2b6@nixpkgs.nixlore.dev>
In-Reply-To: <135961@nixpkgs.nixlore.dev>
References: <135961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135961/commits/08b86004a2b671a4e51d8d4b8f4cb6c54ada23b9
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since #105784 is fixed now
---
 pkgs/applications/misc/mucommander/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/misc/mucommander/default.nix b/pkgs/applications/misc/mucommander/default.nix
index c42ae1e815b3..648b4951504f 100644
--- a/pkgs/applications/misc/mucommander/default.nix
+++ b/pkgs/applications/misc/mucommander/default.nix
@@ -81,9 +81,6 @@ in stdenv.mkDerivation {
     description = "Cross-platform file manager";
     license = licenses.gpl3;
     maintainers = with maintainers; [ volth ];
-    # build is broken on MacOS
-    # https://github.com/NixOS/nixpkgs/pull/105784
-    broken = stdenv.isDarwin;
     platforms = platforms.all;
   };
 }
