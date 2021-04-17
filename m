From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] plover.dev: remove unneeded postPatch
Date: Sat, 17 Apr 2021 12:17:05 +0000
Message-ID: <119702.patch.e56884f07836@nixpkgs.nixlore.dev>
In-Reply-To: <119702@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702/commits/e56884f078367066af496211415b344519fc9523
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 0ca1c5a7dbce..eb5255549dad 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -46,10 +46,6 @@ rec {
       sha256 = "1jm6rajlh8nm1b1331pyvp20vxxfwi4nb8wgqlkznf0kkdvfa78a";
     };
 
-    # I'm not sure why we don't find PyQt5 here but there's a similar
-    # sed on many of the platforms Plover builds for
-    postPatch = "sed -i /PyQt5/d setup.cfg";
-
     checkInputs           = [ pytest mock ];
     propagatedBuildInputs = [
       Babel pyqt5 xlib pyserial
