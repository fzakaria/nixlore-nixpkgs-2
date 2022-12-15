From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] morgen: Don't depend on an unsupported electron version
Date: Thu, 15 Dec 2022 09:59:01 +0000
Message-ID: <206215.patch.86e731c63246@nixpkgs.nixlore.dev>
In-Reply-To: <206215@nixpkgs.nixlore.dev>
References: <206215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206215/commits/86e731c6324631e2e7c6029d34f4830352397aaa
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Morgen used to hardcode a dependency on electron 15, which is
unsupported, while it works fine with the latest electron.
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 887b29613371..18563b208717 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9587,9 +9587,7 @@ with pkgs;
 
   mole = callPackage ../tools/networking/mole { };
 
-  morgen = callPackage ../applications/office/morgen {
-    electron = electron_15;
-  };
+  morgen = callPackage ../applications/office/morgen { };
 
   mosh = callPackage ../tools/networking/mosh { };
 
