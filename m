From: "chewblacka" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update kinfocenter.nix
Date: Wed, 29 Jun 2022 08:31:16 +0000
Message-ID: <179543.patch.0012c9043dd5@nixpkgs.nixlore.dev>
In-Reply-To: <179543@nixpkgs.nixlore.dev>
References: <179543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179543/commits/0012c9043dd55c52e7adf214c3c676c8e5242f12
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlink to systemsettings5 overwrites the kinfocenter binary! (explains why when you run kinfocenter it runs systemsettings instead).
Have replaced the symlink name "$out/bin/kinfocenter" with the correct "$out/in/systemsettings5"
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
