From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mandoc: set HOMEBREWDIR on macOS
Date: Mon, 08 Feb 2021 22:02:39 +0000
Message-ID: <112441.patch.ac723dc3c8a8@nixpkgs.nixlore.dev>
In-Reply-To: <112441@nixpkgs.nixlore.dev>
References: <112441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112441/commits/ac723dc3c8a8acff222bc3980b8a13a9e9021d4d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makewhatis(1) from mandoc does some validation of man pages before
indexing them. Among other things it checks if the realpath of the
man page is below the directory that is to be indexed.

For software installed with homebrew man pages under /usr/local/share/man
will be symlinked to /usr/local/Cellar making makewhatis skipping them
while indexing. Setting HOMEBREWDIR creates an exception for this case.

Setting this in nixpkgs

* doesn't hurt in any conceivable way
* accounts for the rare use case that somebody uses homebrew and nix on
  macOS and wants to index their man pages using makewhatis from
  nixpkgs.

As a side note: Yes HOMEBREWDIR could also be (ab)used to allow for
makewhatis indexing man pages on NixOS (which symlink from
/run/current-system/sw/share/man to somewhere in /nix/store). This could
then be used to write an alternative module to documentation.man which
uses mandoc instead of man-db.

I'm very interested in this and currently trying to get a proper patch
for the /nix/store situation into mandoc (ideally for Guix' /gnu/store
as well). If that works out I'm planning to contribute a module for
mandoc based man pages in NixOS.
---
 pkgs/tools/misc/mandoc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
index da756f764d40..54b529076e40 100644
--- a/pkgs/tools/misc/mandoc/default.nix
+++ b/pkgs/tools/misc/mandoc/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     LD_OHASH="-lutil"
     BUILD_DB=0
     CC=${stdenv.cc.targetPrefix}cc
+  '' + lib.optionalString stdenv.isDarwin ''
+    HOMEBREWDIR="/usr/local/Cellar"
   '';
 
   patches = [
