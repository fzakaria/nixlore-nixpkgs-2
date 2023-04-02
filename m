From: "Christopher Bergqvist" <chris@digitalpoetry.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-common: Remove superfluous patch
Date: Sun, 02 Apr 2023 07:33:49 +0000
Message-ID: <224329.patch.cd1e76095a28@nixpkgs.nixlore.dev>
In-Reply-To: <224329@nixpkgs.nixlore.dev>
References: <224329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224329/commits/cd1e76095a283d980cea92e10f9f84caeea413e5
X-GitHub-Login: cbergqvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed on mainline in 2014, see: https://gitlab.gnome.org/GNOME/gnome-common/-/commit/33608985c02e8ff9651c917842010984ff65cf14 "gnome-common: use ACLOCAL_PATH over ACLOCAL_FLAGS"

Not sure why patching was not failing.

One step in getting rid of references to GNOME Bugzilla which has been replaced by GitLab issues and so fetching patches from Bugzilla may eventually start failing.
---
 pkgs/desktops/gnome/core/gnome-common/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-common/default.nix b/pkgs/desktops/gnome/core/gnome-common/default.nix
index cb50396a4040..a9d28fcd4cfc 100644
--- a/pkgs/desktops/gnome/core/gnome-common/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-common/default.nix
@@ -13,12 +13,6 @@ stdenv.mkDerivation rec {
     updateScript = gnome.updateScript { packageName = "gnome-common"; attrPath = "gnome.gnome-common"; };
   };
 
-  patches = [(fetchurl {
-    name = "gnome-common-patch";
-    url = "https://bug697543.bugzilla-attachments.gnome.org/attachment.cgi?id=240935";
-    sha256 = "17abp7czfzirjm7qsn2czd03hdv9kbyhk3lkjxg2xsf5fky7z7jl";
-  })];
-
   propagatedBuildInputs = [ which autoconf automake ]; # autogen.sh which is using gnome-common tends to require which
 
   meta = with lib; {
