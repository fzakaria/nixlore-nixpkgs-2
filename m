From: =?utf-8?q?=C5=81ukasz_Jan_Niemier?= <lukasz@niemier.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix: fetch packages in buildPhase
Date: Fri, 09 Sep 2022 11:28:40 +0000
Message-ID: <190477.patch.acfb05e7762c@nixpkgs.nixlore.dev>
In-Reply-To: <190477@nixpkgs.nixlore.dev>
References: <190477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190477/commits/acfb05e7762c90825cf32872beb2f54f340f10ab
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for that is that sometimes you may need to run additional actions to compile dependencies.

For example when there are Rustler dependencies then you need write access to the `deps/` directory.
With current implementation it is not possible to run any steps after deps are fetched but before these
are installed. This change allows user to use `postBuild` step to contain such actions. Additionally it adds
support for providing custom `nativeBuildInputs` that may be needed for above step.
---
 pkgs/development/beam-modules/fetch-mix-deps.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
index ac6d5f3c8b92..1060528ad73c 100644
--- a/pkgs/development/beam-modules/fetch-mix-deps.nix
+++ b/pkgs/development/beam-modules/fetch-mix-deps.nix
@@ -10,11 +10,12 @@
 , patches ? []
 , elixir ? inputs.elixir
 , hex ? inputs.hex.override { inherit elixir; }
+, nativeBuildInputs ? []
 , ...
 }@attrs:
 
 stdenvNoCC.mkDerivation (attrs // {
-  nativeBuildInputs = [ elixir hex cacert git ];
+  nativeBuildInputs = nativeBuildInputs ++ [ elixir hex cacert git ];
 
   MIX_ENV = mixEnv;
   MIX_DEBUG = if debug then 1 else 0;
@@ -41,11 +42,14 @@ stdenvNoCC.mkDerivation (attrs // {
 
   inherit patches;
 
-  dontBuild = true;
+  buildPhase = ''
+    runHoop preBuild
+    mix deps.get --only ${mixEnv}
+    runHook postBuild
+  '';
 
   installPhase = attrs.installPhase or ''
     runHook preInstall
-    mix deps.get --only ${mixEnv}
     find "$TEMPDIR/deps" -path '*/.git/*' -a ! -name HEAD -exec rm -rf {} +
     cp -r --no-preserve=mode,ownership,timestamps $TEMPDIR/deps $out
     runHook postInstall
