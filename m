From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: use commit instead of tag
Date: Sat, 27 Feb 2021 20:20:37 +0000
Message-ID: <114588.patch.42a1a2292283@nixpkgs.nixlore.dev>
In-Reply-To: <114588@nixpkgs.nixlore.dev>
References: <114588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114588/commits/42a1a2292283e7bd50725bd5632cceff37b6bb5c
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the repo appears to be somewhat corrupted and switching to the tag
from nix-build does not currently work consistently.

https://github.com/NixOS/nixpkgs/issues/114439
---
 .../linux/firmware/firmware-linux-nonfree/default.nix         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
index 6801256c7d36..8c1eb1b0da84 100644
--- a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
+++ b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
@@ -6,7 +6,9 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
-    rev = lib.replaceStrings ["-"] [""] version;
+    # the repo is somewhat corrupted and the tags don't currently work...
+    # rev = lib.replaceStrings ["-"] [""] version;
+    rev = "b79d2396bc630bfd9b4058459d3e82d7c3428599";
     sha256 = "0c85cd659312isfz1r87qswsgfhy0rljagcwspnvjljqrh9bsgzq";
   };
 
