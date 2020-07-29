From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wineStaging: don't disable xact_initial
Date: Wed, 29 Jul 2020 05:04:16 +0000
Message-ID: <94137.patch.3ab9c66d5dec@nixpkgs.nixlore.dev>
In-Reply-To: <94137@nixpkgs.nixlore.dev>
References: <94137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94137/commits/3ab9c66d5decbf7033ad36deaa4fa581107c6c85
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/sources.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index 5409c7149cbe..3c477d74d0fd 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -54,7 +54,7 @@ in rec {
     rev = "v${version}";
 
     # Just keep list empty, if current release haven't broken patchsets
-    disabledPatchsets = [ "xactengine-initial" ];
+    disabledPatchsets = [];
   };
 
   winetricks = fetchFromGitHub rec {
