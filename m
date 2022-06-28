From: "chewblacka" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update kinfocenter.nix
Date: Tue, 28 Jun 2022 22:11:00 +0000
Message-ID: <179493.patch.a81a236e5419@nixpkgs.nixlore.dev>
In-Reply-To: <179493@nixpkgs.nixlore.dev>
References: <179493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179493/commits/a81a236e5419d20470b640afd61c0160a1242375
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current symlink to systemsettings5 overwrites the kinfocenter binary!
(explains why running kinfocenter opens systemsettings instead of kinfocenter).
Have renamed the symlink from $out/bin/kinfocenter to the correct $out/bin/systemsettings5
---
 pkgs/desktops/plasma-5/kinfocenter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/kinfocenter.nix b/pkgs/desktops/plasma-5/kinfocenter.nix
index 662662cdb2fd..28e94471ff19 100644
--- a/pkgs/desktops/plasma-5/kinfocenter.nix
+++ b/pkgs/desktops/plasma-5/kinfocenter.nix
@@ -22,6 +22,6 @@ mkDerivation {
     # fix wrong symlink of infocenter pointing to a 'systemsettings5' binary in
     # the same directory, while it is actually located in a completely different
     # store path
-    ln -sf ${lib.getBin systemsettings}/bin/systemsettings5 $out/bin/kinfocenter
+    ln -sf ${lib.getBin systemsettings}/bin/systemsettings5 $out/bin/systemsettings5
   '';
 }
