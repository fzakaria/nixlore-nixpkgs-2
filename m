From: "Nathan Jaremko" <nathan.jaremko@getcensus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fix typo
Date: Fri, 06 Jan 2023 18:25:59 +0000
Message-ID: <209353.patch.84ebfb140f05@nixpkgs.nixlore.dev>
In-Reply-To: <209353@nixpkgs.nixlore.dev>
References: <209353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209353/commits/84ebfb140f0529e39c7c65e38d187a7af84ce2dd
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 59b63b199f51..ec1bf56eff48 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -91,7 +91,7 @@ let
         enableParallelBuilding = true;
 
         patches =
-          lib.optionals (import ./patchsets.nix {
+          ops useRailsExpress (import ./patchsets.nix {
             inherit patchSet useRailsExpress ops fetchpatch;
             patchLevel = ver.patchLevel;
           }).${ver.majMinTiny}
