From: "chewblacka" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Changed symlink to stop it overwriting binary
Date: Wed, 29 Jun 2022 11:04:38 +0000
Message-ID: <179558.patch.0ea68830a354@nixpkgs.nixlore.dev>
In-Reply-To: <179558@nixpkgs.nixlore.dev>
References: <179558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179558/commits/0ea68830a354354ce0f442e9990bf5b734bc3ee3
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlink in line25 is incorrectly named and overwrites the kinfocenter binary! (This explains why when you run kinfocenter on nixos it opens up systemsettings instead). Have renamed "$out/bin/kinfocenter" to the correct "$out/bin/systemsettings5".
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
