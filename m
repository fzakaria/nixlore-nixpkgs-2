From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: pass nixpkgs-revision instead of nixpkgs
Date: Thu, 13 Apr 2023 19:30:17 +0000
Message-ID: <226061.patch.ca08ad1a035a@nixpkgs.nixlore.dev>
In-Reply-To: <226061@nixpkgs.nixlore.dev>
References: <226061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226061/commits/ca08ad1a035a60533595cb7926cb10b923e5f1d7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `doc` expressions take both a `pkgs` packageset as well as a
`nixpkgs` argument whose purpose is unclear.

I traced all the usage of `nixpkgs` and it appears to be simply "any
attrset with a `revision` attribute".  Let's replace this argument
with `nixpkgs-revision` so people know what its purpose is.

I did not change the arguments to `doc/default.nix` because it might
be considered an exposed public interface (does Hydra
`nix-instantiate` it directly?).  We should give it an entry in
all-packages.nix and access it that way.
---
 doc/default.nix                            | 2 +-
 doc/doc-support/default.nix                | 4 ++--
 doc/doc-support/lib-function-locations.nix | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index ac405c379038..9256818ac323 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,6 +1,6 @@
 { pkgs ? (import ./.. { }), nixpkgs ? { }}:
 let
-  doc-support = import ./doc-support { inherit pkgs nixpkgs; };
+  doc-support = import ./doc-support { inherit pkgs; nixpkgs-revision = nixpkgs.revision; };
 in pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
 
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index bea3e12a70b3..0507588e23d4 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -1,4 +1,4 @@
-{ pkgs ? (import ../.. {}), nixpkgs ? { }}:
+{ pkgs ? (import ../.. {}), nixpkgs-revision }:
 let
   inherit (pkgs) lib;
   inherit (lib) hasPrefix removePrefix;
@@ -18,7 +18,7 @@ let
     { name = "cli"; description = "command-line serialization functions"; }
   ];
 
-  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
+  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs-revision libsets; };
   functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs libsets; };
   version = pkgs.lib.version;
 
diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
index 3ede09ba50f5..0d1c3a18e962 100644
--- a/doc/doc-support/lib-function-locations.nix
+++ b/doc/doc-support/lib-function-locations.nix
@@ -1,6 +1,6 @@
-{ pkgs, nixpkgs ? { }, libsets }:
+{ pkgs, nixpkgs-revision ? "master", libsets }:
 let
-  revision = pkgs.lib.trivial.revisionWithDefault (nixpkgs.revision or "master");
+  revision = pkgs.lib.trivial.revisionWithDefault nixpkgs-revision;
 
   libDefPos = prefix: set:
     builtins.concatMap
