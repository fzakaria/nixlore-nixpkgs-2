From: "m9tdev" <m9tdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] rivet: fix rivet-mkhtml (#227504)
Date: Thu, 11 May 2023 13:19:51 +0000
Message-ID: <231290.patch.100cf8a69f8a@nixpkgs.nixlore.dev>
In-Reply-To: <231290@nixpkgs.nixlore.dev>
References: <231290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231290/commits/100cf8a69f8a83220f16321c7cfd628aafa73367
X-GitHub-Login: m9tdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 703fd26f1f0fdd26a37157c316147b3bfd0a9071)
---
 pkgs/development/libraries/physics/rivet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
index 1b97997c5c11..34fceb85d1c4 100644
--- a/pkgs/development/libraries/physics/rivet/default.nix
+++ b/pkgs/development/libraries/physics/rivet/default.nix
@@ -51,7 +51,8 @@ stdenv.mkDerivation rec {
       --replace '"less"' '"${less}/bin/less"'
     substituteInPlace bin/rivet-mkhtml \
       --replace '"make-plots"' \"$out/bin/make-plots\" \
-      --replace '"rivet-cmphistos"' \"$out/bin/rivet-cmphistos\"
+      --replace '"rivet-cmphistos"' \"$out/bin/rivet-cmphistos\" \
+      --replace 'ch_cmd = [sys.executable, os.path.join(os.path.dirname(__file__),' 'ch_cmd = [('
   '';
 
   configureFlags = [
