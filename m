From: "Ben Mezger (seds)" <benmezger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-gaps: Set platform to BSD and Linux like
Date: Sun, 23 Aug 2020 20:28:09 +0000
Message-ID: <96116.patch.bf3f39789dfe@nixpkgs.nixlore.dev>
In-Reply-To: <96116@nixpkgs.nixlore.dev>
References: <96116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96116/commits/bf3f39789dfe739b762ce6768bc9289bfe74c424
X-GitHub-Login: benmezger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/gaps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/gaps.nix b/pkgs/applications/window-managers/i3/gaps.nix
index fa1c97c14c1d..f4a858d1e75d 100644
--- a/pkgs/applications/window-managers/i3/gaps.nix
+++ b/pkgs/applications/window-managers/i3/gaps.nix
@@ -20,7 +20,7 @@ i3.overrideAttrs (oldAttrs : rec {
     homepage    = "https://github.com/Airblader/i3";
     maintainers = with maintainers; [ fmthoma ];
     license     = licenses.bsd3;
-    platforms   = platforms.all;
+    platforms   = platforms.linux ++ platforms.netbsd ++ platforms.openbsd;
 
     longDescription = ''
       Fork of i3wm, a tiling window manager primarily targeted at advanced users
