From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] morgen: Hardcode the electron version
Date: Thu, 15 Dec 2022 09:59:02 +0000
Message-ID: <206215.patch.af78b78d1af8@nixpkgs.nixlore.dev>
In-Reply-To: <206215@nixpkgs.nixlore.dev>
References: <206215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206215/commits/af78b78d1af817baee49dfe07aa32a274384c3ae
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the policy for electron packages per https://github.com/NixOS/nixpkgs/pull/201768#issuecomment-1320158496
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18563b208717..e443de0a2acb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9587,7 +9587,9 @@ with pkgs;
 
   mole = callPackage ../tools/networking/mole { };
 
-  morgen = callPackage ../applications/office/morgen { };
+  morgen = callPackage ../applications/office/morgen {
+    electron = electron_22;
+  };
 
   mosh = callPackage ../tools/networking/mosh { };
 
