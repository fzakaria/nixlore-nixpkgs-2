From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.dremel3dpy: removal of pinning is no longer needed
Date: Tue, 28 Jun 2022 04:25:40 +0000
Message-ID: <179407.patch.6e819e825158@nixpkgs.nixlore.dev>
In-Reply-To: <179407@nixpkgs.nixlore.dev>
References: <179407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179407/commits/6e819e825158ba6206cd4438dd5e373046adf5ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dremel3dpy/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/dremel3dpy/default.nix b/pkgs/development/python-modules/dremel3dpy/default.nix
index e7a777021b18..b734311b1591 100644
--- a/pkgs/development/python-modules/dremel3dpy/default.nix
+++ b/pkgs/development/python-modules/dremel3dpy/default.nix
@@ -35,11 +35,6 @@ buildPythonPackage rec {
     yarl
   ];
 
-  postPatch = ''
-    # Ignore the pinning
-    sed -i -e "s/==[0-9.]*//" setup.py
-  '';
-
   # Module has no tests
   doCheck = false;
 
