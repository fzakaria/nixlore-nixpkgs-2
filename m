From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpvScritps.convert: mark as broken
Date: Tue, 20 Apr 2021 18:25:48 +0000
Message-ID: <119968.patch.ab7032446922@nixpkgs.nixlore.dev>
In-Reply-To: <119968@nixpkgs.nixlore.dev>
References: <119968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119968/commits/ab7032446922199e05b07b6adb4c32b0e191be33
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: #113202
---
 pkgs/applications/video/mpv/scripts/convert.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/convert.nix b/pkgs/applications/video/mpv/scripts/convert.nix
index b7d6ea88fe16..2ff335b083a6 100644
--- a/pkgs/applications/video/mpv/scripts/convert.nix
+++ b/pkgs/applications/video/mpv/scripts/convert.nix
@@ -39,6 +39,8 @@ stdenvNoCC.mkDerivation {
       and Alt+W again to mark the end of the clip. Then a settings window opens.
     '';
     license = licenses.unfree;
+    # script crashes mpv. See https://github.com/NixOS/nixpkgs/issues/113202
+    broken = true;
   };
 }
 
