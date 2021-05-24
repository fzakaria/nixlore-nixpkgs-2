From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: Use the main qt5 libraries set
Date: Mon, 24 May 2021 19:05:13 +0000
Message-ID: <124287.patch.514828a49743@nixpkgs.nixlore.dev>
In-Reply-To: <124287@nixpkgs.nixlore.dev>
References: <124287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124287/commits/514828a49743c3e92eb0b4bbb81809c4f71edba3
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine with it, so no need to pin an older version.

(This originally was triggered by qtwebengine failing for Qt514.
The build has been fixed on master in the meantime, but I guess it still
makes sense)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04626fa74517..101aaabfa5d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22358,7 +22358,7 @@ in
     inherit (plasma5Packages) breeze-icons;
   };
 
-  zeal = libsForQt514.callPackage ../data/documentation/zeal { };
+  zeal = libsForQt5.callPackage ../data/documentation/zeal { };
 
   zilla-slab = callPackage ../data/fonts/zilla-slab { };
 
