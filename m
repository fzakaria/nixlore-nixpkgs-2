From: "Quentin Smith" <quentin@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xquartz: Copy fonts to avoid ELOOP
Date: Wed, 26 Apr 2023 06:27:23 +0000
Message-ID: <228272.patch.77f296ec593b@nixpkgs.nixlore.dev>
In-Reply-To: <228272@nixpkgs.nixlore.dev>
References: <228272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228272/commits/77f296ec593b4e07b5bd3b50f15d48a0c65c0d77
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xquartz/system-fonts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xquartz/system-fonts.nix b/pkgs/servers/x11/xquartz/system-fonts.nix
index db47f8afe015..13670978ec0b 100644
--- a/pkgs/servers/x11/xquartz/system-fonts.nix
+++ b/pkgs/servers/x11/xquartz/system-fonts.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     find $fontDirs -type f -o -type l | while read i; do
       j="''${i##*/}"
       if ! test -e "$out/share/X11-fonts/''${j}"; then
-        ln -s "$i" "$out/share/X11-fonts/''${j}";
+        cp "$i" "$out/share/X11-fonts/''${j}";
       fi;
     done;
     cd $out/share/X11-fonts/
