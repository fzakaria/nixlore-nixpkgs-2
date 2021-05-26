From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/mkDerivation: derive pname and version when not given
Date: Wed, 26 May 2021 16:55:16 +0000
Message-ID: <124520.patch.ab64e0c633e0@nixpkgs.nixlore.dev>
In-Reply-To: <124520@nixpkgs.nixlore.dev>
References: <124520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124520/commits/ab64e0c633e03a3ea640df5e1087e13c1f5609f4
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 4536024c5118..db72ac2a3132 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -218,7 +218,15 @@ in rec {
               if attrs ? name
               then attrs.name + hostSuffix
               else "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}";
-        }) // {
+        }) // (let
+          # If only `name` is given, automatically derive pname and version:
+          pname = lib.getName attrs.name;
+          version = lib.getVersion attrs.name;
+        in
+          lib.optionalAttrs
+            (!(attrs ? pname || attrs ? version) && attrs ? name && pname != "" && version != "")
+            { inherit pname version; }
+        ) // {
           builder = attrs.realBuilder or stdenv.shell;
           args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
           inherit stdenv;
