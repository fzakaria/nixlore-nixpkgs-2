From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] swift: sync wrapper with cc-wrapper
Date: Sat, 23 Sep 2023 19:30:14 +0000
Message-ID: <256956.patch.d99f09e36c00@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956/commits/d99f09e36c009d9c39bd263d525866a26ebbc28c
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer need the swift-driver patch to handle bash fds.
---
 .../compilers/swift/compiler/default.nix        | 10 +++++-----
 .../compilers/swift/swift-driver/default.nix    |  6 ------
 .../compilers/swift/wrapper/default.nix         | 11 ++++++-----
 .../compilers/swift/wrapper/wrapper.sh          | 17 ++++++++++-------
 4 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 76c2da0a656a..74e080d5796b 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -142,9 +142,9 @@ let
   # Create a tool used during the build to create a custom swift wrapper for
   # each of the swift executables produced by the build.
   #
-  # The build produces several `swift-frontend` executables during
-  # bootstrapping. Each of these has numerous aliases via symlinks, and the
-  # executable uses $0 to detect what tool is called.
+  # The build produces a `swift-frontend` executable per bootstrap stage. Each
+  # of these has one or more aliases via symlinks, and the executable uses $0
+  # to detect what tool is called.
   wrapperParams = {
     inherit bintools;
     default_cc_wrapper = clang; # Instead of `@out@` in the original.
@@ -153,7 +153,7 @@ let
     suffixSalt = lib.replaceStrings ["-" "."] ["_" "_"] targetPlatform.config;
     use_response_file_by_default = 1;
     swiftDriver = "";
-    # NOTE: @prog@ needs to be filled elsewhere.
+    # NOTE: @prog@ and @progName@ need to be filled elsewhere.
   };
   swiftWrapper = runCommand "swift-wrapper.sh" wrapperParams ''
     substituteAll '${../wrapper/wrapper.sh}' "$out"
@@ -167,7 +167,7 @@ let
     mv "$targetFile" "$unwrappedSwift"
     sed < '${swiftWrapper}' > "$targetFile" \
       -e "s|@prog@|'$unwrappedSwift'|g" \
-      -e 's|exec "$prog"|exec -a "$0" "$prog"|g'
+      -e 's|@progName@|"$0"|g'
     chmod a+x "$targetFile"
   '';
 
diff --git a/pkgs/development/compilers/swift/swift-driver/default.nix b/pkgs/development/compilers/swift/swift-driver/default.nix
index d69a4da0eb3e..0a60af66736b 100644
--- a/pkgs/development/compilers/swift/swift-driver/default.nix
+++ b/pkgs/development/compilers/swift/swift-driver/default.nix
@@ -39,12 +39,6 @@ stdenv.mkDerivation {
     ./patches/nix-resource-root.patch
     ./patches/disable-catalyst.patch
     ./patches/linux-fix-linking.patch
-    # TODO: Replace with branch patch once merged:
-    # https://github.com/apple/swift-driver/pull/1197
-    (fetchpatch {
-      url = "https://github.com/apple/swift-driver/commit/d3ef9cdf4871a58eddec7ff0e28fe611130da3f9.patch";
-      hash = "sha256-eVBaKN6uzj48ZnHtwGV0k5ChKjak1tDCyE+wTdyGq2c=";
-    })
     # Prevent a warning about SDK directories we don't have.
     (substituteAll {
       src = ./patches/prevent-sdk-dirs-warnings.patch;
diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
index 0c7e0f8cbcf8..3de598ba1a16 100644
--- a/pkgs/development/compilers/swift/wrapper/default.nix
+++ b/pkgs/development/compilers/swift/wrapper/default.nix
@@ -28,11 +28,12 @@ stdenv.mkDerivation (swift._wrapperParams // {
     ln -s -t $out/bin/ $swift/bin/swift*
 
     # Replace specific binaries with wrappers.
-    for executable in swift swiftc swift-frontend; do
-      export prog=$swift/bin/$executable
-      rm $out/bin/$executable
-      substituteAll '${./wrapper.sh}' $out/bin/$executable
-      chmod a+x $out/bin/$executable
+    for progName in swift swiftc swift-frontend; do
+      prog=$swift/bin/$progName
+      export prog progName
+      rm $out/bin/$progName
+      substituteAll '${./wrapper.sh}' $out/bin/$progName
+      chmod a+x $out/bin/$progName
     done
 
     ${lib.optionalString useSwiftDriver ''
diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
index 0ac066d340d6..431ba1679ae5 100644
--- a/pkgs/development/compilers/swift/wrapper/wrapper.sh
+++ b/pkgs/development/compilers/swift/wrapper/wrapper.sh
@@ -19,7 +19,7 @@ expandResponseParams "$@"
 # and doesn't understand linker flags. This follows logic in
 # `lib/DriverTool/driver.cpp`.
 prog=@prog@
-progName="$(basename "$prog")"
+progName=@progName@
 firstArg="${params[0]:-}"
 isFrontend=0
 isRepl=0
@@ -48,7 +48,7 @@ case "$firstArg" in
         ;;
     -modulewrap)
         # Don't wrap this integrated tool.
-        exec "$prog" "${params[@]}"
+        exec -a "$progName" "$prog" "${params[@]}"
         ;;
     repl)
         isRepl=1
@@ -208,8 +208,8 @@ done
 for i in ${NIX_SWIFTFLAGS_COMPILE_BEFORE:-}; do
     extraBefore+=("$i")
 done
-addCFlagsToList extraAfter $NIX_CFLAGS_COMPILE_@suffixSalt@
-addCFlagsToList extraBefore ${hardeningCFlags[@]+"${hardeningCFlags[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@
+addCFlagsToList extraAfter ${hardeningCFlagsAfter[@]+"${hardeningCFlagsAfter[@]}"} $NIX_CFLAGS_COMPILE_@suffixSalt@
+addCFlagsToList extraBefore ${hardeningCFlagsBefore[@]+"${hardeningCFlagsBefore[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@
 
 if [ "$dontLink" != 1 ]; then
 
@@ -279,12 +279,15 @@ PATH="$path_backup"
 # Old bash workaround, see above.
 
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
-    exec "$prog" @<(printf "%q\n" \
+    responseFile=$(mktemp --tmpdir swift-params.XXXXXX)
+    trap 'rm -f -- "$responseFile"' EXIT
+    printf "%q\n" \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
-       ${extraAfter+"${extraAfter[@]}"})
+       ${extraAfter+"${extraAfter[@]}"} > "$responseFile"
+    (exec -a "$progName" "$prog" "@$responseFile")
 else
-    exec "$prog" \
+    exec -a "$progName" "$prog" \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
        ${extraAfter+"${extraAfter[@]}"}
