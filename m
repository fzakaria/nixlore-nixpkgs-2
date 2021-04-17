From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Revert "plover.dev: change python entry point"
Date: Sat, 17 Apr 2021 12:17:07 +0000
Message-ID: <119702.patch.98e65e33e351@nixpkgs.nixlore.dev>
In-Reply-To: <119702@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702/commits/98e65e33e351eb6cdf003510c4c7e36ecfab1905
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3a6ac8e6d351e966baaf40a5ce573b0d7fd79238.

this change prevents starting in my user environment
  (still works in a pure shell)
---
 pkgs/applications/misc/plover/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index bf3bd7db96af..eb5255549dad 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -46,11 +46,6 @@ rec {
       sha256 = "1jm6rajlh8nm1b1331pyvp20vxxfwi4nb8wgqlkznf0kkdvfa78a";
     };
 
-    # upstream recommendation
-    postPatch = ''
-      sed -i 's/^\(\s*plover = plover.\)main:main$/\1dist_main:main/' setup.cfg
-    '';
-
     checkInputs           = [ pytest mock ];
     propagatedBuildInputs = [
       Babel pyqt5 xlib pyserial
