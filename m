From: "Christopher League" <league@contrapunctus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Tue, 23 Feb 2021 16:10:31 +0000
Message-ID: <114132.patch.08e07434e07e@nixpkgs.nixlore.dev>
In-Reply-To: <114132@nixpkgs.nixlore.dev>
References: <114132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114132/commits/08e07434e07e8a127cf576c87cb35a05cf6b1344
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying suggested simplification: inline `let`

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/clips/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
index bd2444eb04f8..f06be948614f 100644
--- a/pkgs/development/interpreters/clips/default.nix
+++ b/pkgs/development/interpreters/clips/default.nix
@@ -3,10 +3,8 @@
 stdenv.mkDerivation rec {
   version = "6.31";
   pname = "clips";
-  src = let v = builtins.replaceStrings [ "." ] [ "" ] version;
   in fetchurl {
-    url =
-      "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${v}.tar.gz";
+    url = "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${builtins.replaceStrings [ "." ] [ "" ] version}.tar.gz";
     sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";
   };
   makeFlags = [ "-C" "core" ];
