From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/60] bird: 2.13 -> 2.13.1
Date: Fri, 23 Jun 2023 03:15:50 +0000
Message-ID: <239281.patch.df70c9437d78@nixpkgs.nixlore.dev>
In-Reply-To: <239281@nixpkgs.nixlore.dev>
References: <239281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239281/commits/df70c9437d78b416c8c34bd652a3cf258bfc3165
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When a case statement in filter had an empty branch, it crashed BIRD. This bug
> applies to versions 2.13 and 2.0.12. Version 2.0.11 is not affected.
> Also we fixed a bug in BGP Roles manifesting when the other party sent no
> capabilities at all.

https://trubka.network.cz/pipermail/bird-users/2023-June/017034.html
---
 pkgs/servers/bird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/bird/default.nix b/pkgs/servers/bird/default.nix
index a918c5c00262..0c1b366178f1 100644
--- a/pkgs/servers/bird/default.nix
+++ b/pkgs/servers/bird/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bird";
-  version = "2.13";
+  version = "2.13.1";
 
   src = fetchurl {
     url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
-    hash = "sha256-jYlePjEYgOnvuIi0OGy+wvfhi/uDNOjUyMp8Q0EJJjg=";
+    hash = "sha256-l7uNV76bxQg+K1ZkFtJ+MUFihWoSynx34gLkZ9INQIA=";
   };
 
   nativeBuildInputs = [ flex bison ];
