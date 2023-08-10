From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/picom: use lib.getExe
Date: Thu, 10 Aug 2023 17:52:13 +0000
Message-ID: <248390.patch.e0fad0515b78@nixpkgs.nixlore.dev>
In-Reply-To: <248390@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390/commits/e0fad0515b7821648183363f4efb616adfafc429
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jian Lin <75130626+jian-lin@users.noreply.github.com>
---
 nixos/modules/services/x11/picom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 91463724c072..3df0ea9e60bb 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -303,7 +303,7 @@ in {
       };
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/picom --config ${configFile}";
+        ExecStart = "${getExe cfg.package} --config ${configFile}";
         RestartSec = 3;
         Restart = "always";
       };
