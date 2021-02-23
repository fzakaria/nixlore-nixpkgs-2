From: "Christopher League" <league@contrapunctus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Apply suggestions from code review
Date: Tue, 23 Feb 2021 16:10:30 +0000
Message-ID: <114132.patch.49888f6854fd@nixpkgs.nixlore.dev>
In-Reply-To: <114132@nixpkgs.nixlore.dev>
References: <114132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114132/commits/49888f6854fd3eb20fd3a6dcb4cbdf88a51ca9aa
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/clips/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
index c9b27f818605..bd2444eb04f8 100644
--- a/pkgs/development/interpreters/clips/default.nix
+++ b/pkgs/development/interpreters/clips/default.nix
@@ -9,11 +9,7 @@ stdenv.mkDerivation rec {
       "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${v}.tar.gz";
     sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";
   };
-  buildPhase = ''
-    runHook preBuild
-    make -C core
-    runHook postBuild
-  '';
+  makeFlags = [ "-C" "core" ];
   installPhase = ''
     runHook preInstall
     install -D -t $out/bin core/clips
