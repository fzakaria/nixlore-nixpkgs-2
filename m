From: "Simone Mosciatti" <simone.mosciatti@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Sat, 12 Dec 2020 16:34:32 +0000
Message-ID: <106758.patch.268a9aecdcde@nixpkgs.nixlore.dev>
In-Reply-To: <106758@nixpkgs.nixlore.dev>
References: <106758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106758/commits/268a9aecdcde318a2c596c74c1ae60c45aa46be4
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autogen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
index 23235499cfbd..e8b084d05e56 100644
--- a/pkgs/development/tools/misc/autogen/default.nix
+++ b/pkgs/development/tools/misc/autogen/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
   '' + stdenv.lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # remove /build/** from RPATHs
     for f in "$bin"/bin/*; do
-      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)/build/[^:]*:@\1@g')"
+      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)'$TEMP'[^:]*:@\1@g')"
       patchelf --set-rpath "$nrp" "$f"
     done
   '';
