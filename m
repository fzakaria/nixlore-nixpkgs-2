From: =?utf-8?q?R=C3=A9my_Gr=C3=BCnblatt?= <remy@grunblatt.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant: prevent writing non-writable configuration
Date: Tue, 16 Nov 2021 12:56:34 +0000
Message-ID: <146241.patch.9b2faeb38e6f@nixpkgs.nixlore.dev>
In-Reply-To: <146241@nixpkgs.nixlore.dev>
References: <146241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146241/commits/9b2faeb38e6f4f33f69d356a000cd5aef02a89c9
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/supplicant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index eb24130e519a..8df450a11c63 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -43,7 +43,7 @@ let
         path = [ pkgs.coreutils ];
 
         preStart = ''
-          ${optionalString (suppl.configFile.path!=null) ''
+          ${optionalString (suppl.configFile.path!=null && suppl.configFile.writable) ''
             (umask 077 && touch -a "${suppl.configFile.path}")
           ''}
           ${optionalString suppl.userControlled.enable ''
