From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages: pass pkg-config to more packages
Date: Wed, 12 Apr 2023 08:32:52 +0000
Message-ID: <225861.patch.72767191ddac@nixpkgs.nixlore.dev>
In-Reply-To: <225861@nixpkgs.nixlore.dev>
References: <225861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225861/commits/72767191ddac3de79e458d740ac0bbfc44287724
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index e81d17b9df63..ac0ae5e4bbb9 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -30,10 +30,10 @@ in {
   dbus = addToBuildInputsWithPkgConfig pkgs.dbus;
   epoxy = addToPropagatedBuildInputsWithPkgConfig pkgs.libepoxy;
   espeak = addToBuildInputsWithPkgConfig pkgs.espeak-ng;
-  exif = old: (brokenOnDarwin old) // (addToBuildInputs pkgs.libexif old);
-  expat = old: (brokenOnDarwin old) // (addToBuildInputs pkgs.expat old);
+  exif = addToBuildInputsWithPkgConfig pkgs.libexif;
+  expat = addToBuildInputsWithPkgConfig pkgs.expat;
   ezxdisp = addToBuildInputsWithPkgConfig pkgs.xorg.libX11;
-  freetype = old: (brokenOnDarwin old) // (addToBuildInputs pkgs.freetype old);
+  freetype = addToBuildInputsWithPkgConfig pkgs.freetype;
   fuse = addToBuildInputsWithPkgConfig pkgs.fuse;
   # git = addToBuildInputsWithPkgConfig pkgs.libgit2;
   glfw3 = addToBuildInputsWithPkgConfig pkgs.glfw3;
