From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] allow passing in MIX_ENV and cleanup
Date: Sun, 09 May 2021 19:10:44 +0000
Message-ID: <122374.patch.a48b3ff777c5@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/a48b3ff777c5a37b702dcccf60a6e58c92b2ba59
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/beam.section.md    |  2 +-
 pkgs/development/beam-modules/build-mix.nix | 80 +++++++++------------
 pkgs/development/beam-modules/mix-bootstrap |  7 +-
 3 files changed, 40 insertions(+), 49 deletions(-)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 1d4f94310ec6..2a4753a11991 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -34,7 +34,7 @@ Erlang.mk works exactly as expected. There is a bootstrap process that needs to
 
 For Elixir applications use `mixRelease` to make a release. See examples for more details.
 
-There is also a `buildMix` helper, whose behavior is closer to that of `buildErlangMk` and `buildRebar3`. The primary difference is that `mixRelease` fetches dependencies using `mix deps.get` and builds a release, `buildRebar3` accepts a list of dependencies in the `beamDeps` and compiles the package without buliding a release.
+There is also a `buildMix` helper, whose behavior is closer to that of `buildErlangMk` and `buildRebar3`. The primary difference is that mixRelease makes a release, while buildMix only builds the package, making it useful for libraries and other dependencies.
 
 ## How to Install BEAM Packages {#how-to-install-beam-packages}
 
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 4d8c506514c9..f5268e77f6f4 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -3,24 +3,19 @@
 { name
 , version
 , src
-, setupHook ? null
 , buildInputs ? []
 , beamDeps ? []
 , postPatch ? ""
 , compilePorts ? false
-, installPhase ? null
-, buildPhase ? null
-, configurePhase ? null
 , meta ? {}
 , enableDebugInfo ? false
+, mixEnv ? "prod"
 , ... }@attrs:
 
 with lib;
 
 let
 
-  debugInfoFlag = lib.optionalString (enableDebugInfo || elixir.debugInfo) "--debug-info";
-
   shell = drv: stdenv.mkDerivation {
           name = "interactive-shell-${drv.name}";
           buildInputs = [ drv ];
@@ -36,53 +31,46 @@ let
 
     inherit src;
 
-    setupHook = if setupHook == null
-    then writeText "setupHook.sh" ''
-       addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
-    ''
-    else setupHook;
+    MIX_ENV = mixEnv;
+    MIX_DEBUG = if enableDebugInfo then 1 else 0;
+    HEX_OFFLINE = 1;
+
+    setupHook = attrs.setupHook or
+      writeText "setupHook.sh" ''
+        addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
+      '';
 
     inherit buildInputs;
     propagatedBuildInputs = [ hex elixir ] ++ beamDeps;
 
-    configurePhase = if configurePhase == null
-    then ''
+    configurePhase = attrs.configurePhase or ''
       runHook preConfigure
       ${erlang}/bin/escript ${bootstrapper}
       runHook postConfigure
-    ''
-    else configurePhase ;
-
-
-    buildPhase = if buildPhase == null
-    then ''
-        runHook preBuild
-        export HEX_OFFLINE=1
-        export HEX_HOME=`pwd`
-        export MIX_ENV=prod
-        export MIX_NO_DEPS=1
-        mix compile ${debugInfoFlag} --no-deps-check
-        runHook postBuild
-    ''
-    else buildPhase;
-
-    installPhase = if installPhase == null
-    then ''
-        runHook preInstall
-        MIXENV=prod
-        if [ -d "_build/shared" ]; then
-          MIXENV=shared
-        fi
-        mkdir -p "$out/lib/erlang/lib/${name}-${version}"
-        for reldir in src ebin priv include; do
-          fd="_build/$MIXENV/lib/${name}/$reldir"
-          [ -d "$fd" ] || continue
-          cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
-          success=1
-        done
-        runHook postInstall
-    ''
-    else installPhase;
+    '';
+
+    buildPhase = attrs.buildPhase or ''
+      runHook preBuild
+      export HEX_HOME="$TEMPDIR/hex"
+      export MIX_HOME="$TEMPDIR/mix"
+      mix compile --no-deps-check
+      runHook postBuild
+    '';
+
+    installPhase = attrs.installPhase or ''
+      runHook preInstall
+      if [ -d "_build/shared" ]; then
+        MIX_ENV=shared
+      fi
+      mkdir -p "$out/lib/erlang/lib/${name}-${version}"
+      for reldir in src ebin priv include; do
+        fd="_build/$MIX_ENV/lib/${name}/$reldir"
+        [ -d "$fd" ] || continue
+        cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
+        success=1
+      done
+      runHook postInstall
+    '';
 
     passthru = {
       packageName = name;
diff --git a/pkgs/development/beam-modules/mix-bootstrap b/pkgs/development/beam-modules/mix-bootstrap
index 993ac5eaa50f..b1b00c970987 100644
--- a/pkgs/development/beam-modules/mix-bootstrap
+++ b/pkgs/development/beam-modules/mix-bootstrap
@@ -24,6 +24,7 @@
 
 -record(data, {version
               , erl_libs
+              , mixenv
               , root
               , name}).
 
@@ -48,6 +49,7 @@ fixup_app_name(Path) ->
 gather_required_data_from_the_environment(_) ->
     {ok, #data{ version = guard_env("version")
               , erl_libs = os:getenv("ERL_LIBS", [])
+              , mixenv = os:getenv("MIX_ENV", "prod")
               , root = code:root_dir()
               , name = guard_env("name")}}.
 
@@ -64,9 +66,10 @@ guard_env(Name) ->
     end.
 
 -spec bootstrap_libs(#data{}) -> ok.
-bootstrap_libs(#data{erl_libs = ErlLibs}) ->
+bootstrap_libs(#data{erl_libs = ErlLibs, mixenv = MixEnv}) ->
     io:format("Bootstrapping dependent libraries~n"),
-    Target = "_build/prod/lib/",
+    Target = io_lib:format("_build/~s/lib/", [MixEnv]),
+    io:format("Target is ~s", [Target]),
     Paths = string:tokens(ErlLibs, ":"),
     CopiableFiles =
         lists:foldl(fun(Path, Acc) ->
