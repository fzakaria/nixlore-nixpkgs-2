From: "Nathan Jaremko" <nathan.jaremko@getcensus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Attempt fix
Date: Fri, 06 Jan 2023 18:25:56 +0000
Message-ID: <209353.patch.aab59ae04f08@nixpkgs.nixlore.dev>
In-Reply-To: <209353@nixpkgs.nixlore.dev>
References: <209353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209353/commits/aab59ae04f08aba9dd4de09dcd71295015451047
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index c7e01ea0f94d..1f9980a554b1 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -91,10 +91,10 @@ let
         enableParallelBuilding = true;
 
         patches =
-          (import ./patchsets.nix {
+          if useRailsExpress then (import ./patchsets.nix {
             inherit patchSet useRailsExpress ops fetchpatch;
             patchLevel = ver.patchLevel;
-          }).${ver.majMinTiny}
+          }).${ver.majMinTiny} else []
           ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
           ++ op (atLeast30 && useBaseRuby) ./do-not-update-gems-baseruby.patch
           ++ ops (!atLeast30 && rubygemsSupport) [
