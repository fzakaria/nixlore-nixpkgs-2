From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] add comments and make the installPhase more compact
Date: Sun, 09 May 2021 19:10:51 +0000
Message-ID: <122374.patch.abb1b2fec9de@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/abb1b2fec9dec3f2b11798900f215a7bc762b7f5
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 26 +++++++++++----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 22523fc89dfa..9fd7bc5089b6 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -35,6 +35,9 @@ let
 
     # add to ERL_LIBS so other modules can find at runtime.
     # http://erlang.org/doc/man/code.html#code-path
+    # Mix also searches the code path when compiling with the --no-deps-check
+    # flag, which is why there is no complicated booterstrapper like the one
+    # used by buildRebar3.
     setupHook = attrs.setupHook or
       writeText "setupHook.sh" ''
       addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
@@ -54,22 +57,21 @@ let
     installPhase = attrs.installPhase or ''
       runHook preInstall
 
-      # Some packages will use _build/shared instead of honoring the $MIX_ENV
-      # variable.
-      if [ -d "_build/shared" ]; then
-        MIX_ENV=shared
-      fi
-
       # This uses the install path convention established by nixpkgs maintainers
-      # for all beam packages. There is no magic here.
+      # for all beam packages. Changing this will break compatibility with other
+      # builder functions like buildRebar3 and buildErlangMk.
       mkdir -p "$out/lib/erlang/lib/${name}-${version}"
-      for reldir in src ebin priv include; do
-        fd="_build/$MIX_ENV/lib/${name}/$reldir"
-        [ -d "$fd" ] || continue
 
-        # Some builds produce symlinks. They must be followed with -H flag.
-        cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
+      # Some packages like db_connectionn will use _build/shared instead of
+      # honoring the $MIX_ENV variable.
+      for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include} ; do   
+        if test -d $reldir ; then
+          # Some builds produce symlinks (eg: phoenix priv dircetory). They must
+          # be followed with -H flag.
+          cp  -Hrt "$out/lib/erlang/lib/${name}-${version}" "$reldir"
+        fi
       done
+
       runHook postInstall
     '';
 
