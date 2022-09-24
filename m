From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] cc-wrapper: added a post-wrapper hook and example of its use with mini-compile-commands
Date: Sat, 24 Sep 2022 04:30:55 +0000
Message-ID: <192694.patch.0b9c3e24317e@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694/commits/0b9c3e24317e414b10fd871794111f4f121eda71
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md                  | 33 +++++++++++
 pkgs/build-support/cc-wrapper/cc-wrapper.sh   |  6 ++
 .../tools/mini-compile-commands/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/tools/mini-compile-commands/default.nix

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 93351ce1bdb3..4d9d96e2852b 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1409,3 +1409,36 @@ If the libraries lack `-fPIE`, you will get the error `recompile with -fPIE`.
 [^footnote-stdenv-sys-lib-search-path]: It clears the `sys_lib_*search_path` variables in the Libtool script to prevent Libtool from using libraries in `/usr/lib` and such.
 [^footnote-stdenv-build-time-guessing-impurity]: Eventually these will be passed building natively as well, to improve determinism: build-time guessing, as is done today, is a risk of impurity.
 [^footnote-stdenv-per-platform-wrapper]: Each wrapper targets a single platform, so if binaries for multiple platforms are needed, the underlying binaries must be wrapped multiple times. As this is a property of the wrapper itself, the multiple wrappings are needed whether or not the same underlying binaries can target multiple platforms.
+
+
+### CC wrapper post-wrapper-hook {#post-wrapper-hook}
+
+In nixpkgs standard environments, [compilers are wrapped](#cc-wrapper).
+Sometimes it is important to be able to extract the exact compiler invocation used.
+This can be done with a `post-wrapper-hook.sh`.
+If the file `${cc}/nix-support/post-wrapper-hook.sh` exists, it will be sourced by the compiler wrapper just before the compiler is run, allowing the variables set in the wrapper to be extracted.
+
+This functionality is used by the package `mini-compile-commands`, which can be used to generate `compile_commands.json` files.
+The most popular method for doing this is using [bear](https://github.com/rizsotto/Bear), but bear can have trouble distinguishing between invocations of the compiler wrapper and invocations of the unwrapped compiler.
+It provides a function `mini-compile-commands.wrap` which takes a standard environment and returns a new standard environment with a compile commands generating `post-wrapper-hook.sh`.
+
+For example, in the environment
+```
+with (import <nixpkgs> {});
+let llvm = llvmPackages_latest;
+in (mkShell.override {stdenv = ( mini-compile-commands.wrap llvm.stdenv );}) {
+   buildInputs = [ cmake gtest ];
+}
+```
+
+A `compile_commands.json` file can be produced as follows:
+
+```
+$ mini_compile_commands_server.py compile_commands.json &
+
+# record the pid of the mini_compile_commands_server
+$ PID_OF_MINI_COMPILE_COMMANDS_SERVER=$!
+
+$ <your-build-commands>
+$ kill $PID_OF_MINI_COMPILE_COMMANDS_SERVER
+```
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 78759f2cfbbc..50e961e5dd5f 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -219,6 +219,12 @@ fi
 PATH="$path_backup"
 # Old bash workaround, see above.
 
+# if a post-wrapper-hook exists, run it.
+if [[ -e @out@/nix-support/post-wrapper-hook.sh ]]; then
+    compiler=@prog@
+    source @out@/nix-support/post-wrapper-hook.sh
+fi
+
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
     exec @prog@ @<(printf "%q\n" \
        ${extraBefore+"${extraBefore[@]}"} \
diff --git a/pkgs/development/tools/mini-compile-commands/default.nix b/pkgs/development/tools/mini-compile-commands/default.nix
new file mode 100644
index 000000000000..b8e82af37e2a
--- /dev/null
+++ b/pkgs/development/tools/mini-compile-commands/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+}:
+
+rec {
+  # function for wrapping a standard environment to include the
+  # compile commands generation functionality
+  wrap = env:
+    let
+      hook = "ln -s ${package}/bin/post-wrapper-hook.sh $out/nix-support/post-wrapper-hook.sh\n";
+    in
+      env.override (old: {
+        cc = old.cc.overrideAttrs (final: previous: {
+          installPhase = previous.installPhase or "" + hook;
+        });
+        extraBuildInputs = old.extraBuildInputs or [] ++ [ package ];
+      });
+
+  # mini compile commands package. You probably don't want to use this directly.
+  # instead, wrap your standard environment: ( mini-compile-commands.wrap stdenv )
+  package = stdenv.mkDerivation rec {
+    pname = "mini_compile_commands";
+    version = "0.1";
+
+    src = fetchFromGitHub {
+      owner = "danielbarter";
+      repo = "mini_compile_commands";
+      rev = "v${version}";
+      sha256 = "0yDocHY4+DsakFXDnrCa/d4ZTGxjFCW68zB8F5GsRuo=";
+    };
+
+    # specifying python environment variable so that it gets substituted
+    # during install phase
+    python = python3;
+
+    installPhase = ''
+      mkdir -p $out/bin
+      export mini_compile_commands_client=$out/bin/mini_compile_commands_client.py
+      for file in $(ls $src); do
+        substituteAll $src/$file $out/bin/$file
+        chmod +x $out/bin/$file
+      done
+    '';
+
+    meta = with lib; {
+      homepage = "https://github.com/danielbarter/mini_compile_commands";
+      description = "Generate compile_commands.json using nixpkgs infrastructure";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ danielbarter ];
+      platforms = platforms.linux;
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e6891b07f4c..6c24299d9b58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8381,6 +8381,8 @@ with pkgs;
 
   minica = callPackage ../tools/security/minica { };
 
+  mini-compile-commands = callPackage ../development/tools/mini-compile-commands { };
+
   minidlna = callPackage ../tools/networking/minidlna { };
 
   miniplayer = callPackage ../applications/audio/miniplayer { };
