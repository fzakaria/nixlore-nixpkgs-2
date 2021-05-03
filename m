From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.meta.getLicenseFromSpdxId: drop warnings
Date: Mon, 03 May 2021 09:39:37 +0000
Message-ID: <121583.patch.d4e028288b80@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583/commits/d4e028288b80e705ddd8a042a076d110ee6d6bad
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the warnings for lib.meta.getLicenseFromSpdxId fallback
to please the CI and for better user experience.

Create lib.meta.getLicenseFromSpdxId',
for which developers can specify the default value
and possible warning/error.
---
 lib/default.nix |  2 +-
 lib/meta.nix    | 33 +++++++++++++++++++++++++--------
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 8bb06954518b..73da20dcf199 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -112,7 +112,7 @@ let
     inherit (self.derivations) lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
-      hiPrioSet getLicenseFromSpdxId getExe;
+      hiPrioSet getLicenseFromSpdxId getLicenseFromSpdxId' getExe;
     inherit (self.sources) pathType pathIsDirectory cleanSourceFilter
       cleanSource sourceByRegex sourceFilesBySuffices
       commitIdFromGitRepo cleanSourceWith pathHasContext
diff --git a/lib/meta.nix b/lib/meta.nix
index 74b94211552b..7f488e26bdba 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -101,7 +101,8 @@ rec {
     lib.all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);
 
   /* Get the corresponding attribute in lib.licenses
-     from the SPDX ID.
+     from the SPDX ID,
+     or fallback to a lisence attrset of the corresponding name.
      For SPDX IDs, see
      https://spdx.org/licenses
 
@@ -114,18 +115,34 @@ rec {
        lib.getLicenseFromSpdxId "mIt" == lib.licenses.mit
        => true
        lib.getLicenseFromSpdxId "MY LICENSE"
-       => trace: warning: getLicenseFromSpdxId: No license matches the given SPDX ID: MY LICENSE
        => { shortName = "MY LICENSE"; }
   */
-  getLicenseFromSpdxId =
+  getLicenseFromSpdxId = licstr:
+    getLicenseFromSpdxId' licstr { shortName = licstr; };
+
+  /* Get the corresponding attribute in lib.licenses
+     from the SPDX ID,
+     or fallback to the given default value.
+
+     Type:
+       getLicenseFromSpdxId' :: str -> Any -> Any
+
+     Example:
+     lib.getLicenseFromSpdxId' "MIT" null == lib.licenses.mit
+     => true
+     lib.getLicenseFromSpdxId' "MY LICENSE" lib.licenses.free == lib.licenses.free
+     => true
+     lib.getLicenseFromSpdxId' "MY LICENSE" null
+     => null
+     lib.getLicenseFromSpdxId' "MY LICENSE" (builtins.abort "No SPDX ID matches MY LICENSE")
+     => error: evaluation aborted with the following error message: 'No SPDX ID matches MY LICENSE'
+  */
+  getLicenseFromSpdxId' =
     let
       spdxLicenses = lib.mapAttrs (id: ls: assert lib.length ls == 1; builtins.head ls)
         (lib.groupBy (l: lib.toLower l.spdxId) (lib.filter (l: l ? spdxId) (lib.attrValues lib.licenses)));
-    in licstr:
-      spdxLicenses.${ lib.toLower licstr } or (
-        lib.warn "getLicenseFromSpdxId: No license matches the given SPDX ID: ${licstr}"
-        { shortName = licstr; }
-      );
+    in licstr: default:
+      spdxLicenses.${ lib.toLower licstr } or default;
 
   /* Get the path to the main program of a derivation with either
      meta.mainProgram or pname or name
