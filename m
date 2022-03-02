From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDotnetModule: allow fetching nuget dependencies at compile time
Date: Wed, 02 Mar 2022 23:13:23 +0000
Message-ID: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
In-Reply-To: <162548@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548/commits/bfe6e8baa318800c031e295c86294e2e51ee02f5
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows user to specify a hash for the dependencies using
the "nugetSha256" attribute, instead of having to manually generate
a lockfile.

This is done by generating a lockfile with `dotnet restore`, and then
parsing the requested version ranges to see if anything is floating.

Afterwards we generate a nix-based lockfile containing hashes and stable
downloads for each dependency, which we can IFD. The checksum of this
lockfile is specified with "nugetSha256".

We want to use the checksum of the nix-based lockfile instead of hashing
the entire nuget source so that we can independantly fetch all
dependencies, and re-use them across derivations.

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/languages-frameworks/dotnet.section.md    | 35 ++++++---
 .../dotnet/build-dotnet-module/default.nix    | 68 ++++++++++++-----
 .../dotnet/build-dotnet-module/fetch-deps.nix | 73 +++++++++++++++++++
 .../build-dotnet-module/hooks/default.nix     | 12 ++-
 .../hooks/dotnet-configure-hook.sh            | 12 ++-
 .../hooks/dotnet-validate-lockfile.sh         | 67 +++++++++++++++++
 6 files changed, 236 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
 create mode 100644 pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh

diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index 4c245a7544e1..78d8276a8217 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -2,7 +2,7 @@
 
 ## Local Development Workflow {#local-development-workflow}
 
-For local development, it's recommended to use nix-shell to create a dotnet environment:
+For local development, it's recommended to use `nix-shell` to create a dotnet environment:
 
 ```nix
 # shell.nix
@@ -34,7 +34,7 @@ mkShell {
 }
 ```
 
-This will produce a dotnet installation that has the dotnet 3.1, 3.0, and 2.1 sdk. The first sdk listed will have it's cli utility present in the resulting environment. Example info output:
+This will produce a dotnet installation that has the dotnet 3.1, 3.0, and 2.1 SDK. The first SDK listed will have its CLI utility present in the resulting environment. Example info output:
 
 ```ShellSession
 $ dotnet --info
@@ -71,8 +71,13 @@ The `dotnetCorePackages.sdk` contains both a runtime and the full sdk of a given
 
 To package Dotnet applications, you can use `buildDotnetModule`. This has similar arguments to `stdenv.mkDerivation`, with the following additions:
 
-* `projectFile` has to be used for specifying the dotnet project file relative to the source root. These usually have `.sln` or `.csproj` file extensions. This can be an array of multiple projects as well.
-* `nugetDeps` takes either a path to a `deps.nix` file, or a derivation. The `deps.nix` file can be generated using the script attached to `passthru.fetch-deps`. This file can also be generated manually using `nuget-to-nix` tool, which is available in nixpkgs. If the argument is a derivation, it will be used directly and assume it has the same output as `mkNugetDeps`.
+* `projectFile` has to be used for specifying the dotnet project file relative to the source root. These usually have `.sln` or `.csproj` file extensions. This can be a list of multiple projects as well.
+* `nugetSha256` is used to specify the hash of the generated Nix-compatible lockfile containing all NuGet dependencies.
+
+  This requires that no floating version ranges are requested upstream, as we cannot deterministically fetch those. If any unstable version range is requested, an error will be thrown and you will need to use `nugetDeps` instead. This option is mutually exclusive with the `nugetDeps` attribute.
+* `nugetDeps` is used to specify a manually generated Nix-compatible lockfile, in case we cannot deterministically do so.
+
+  A script to generate this file is available as `passthru.fetch-deps`. It can also be generated manually using `nuget-to-nix` tool, which is available in Nixpkgs. If the argument is a derivation, it will be used directly and assume it has the same output as `mkNugetDeps`. This option is mutually exclusive with the `nugetSha256` attribute.
 * `packNupkg` is used to pack project as a `nupkg`, and installs it to `$out/share`. If set to `true`, the derivation can be used as a dependency for another dotnet project by adding it to `projectReferences`.
 * `projectReferences` can be used to resolve `ProjectReference` project items. Referenced projects can be packed with `buildDotnetModule` by setting the `packNupkg = true` attribute and passing a list of derivations to `projectReferences`. Since we are sharing referenced projects as NuGets they must be added to csproj/fsproj files as `PackageReference` as well.
  For example, your project has a local dependency:
@@ -100,7 +105,15 @@ To package Dotnet applications, you can use `buildDotnetModule`. This has simila
 * `dotnetPackFlags` can be used to pass flags to `dotnet pack`. Used only if `packNupkg` is set to `true`.
 * `dotnetFlags` can be used to pass flags to all of the above phases.
 
-When packaging a new application, you need to fetch it's dependencies. You can set `nugetDeps` to an empty string to make the derivation temporarily evaluate, and then run `nix-build -A package.passthru.fetch-deps` to generate it's dependency fetching script. After running the script, you should have the location of the generated lockfile printed to the console. This can be copied to a stable directory. Note that if either `projectFile` or `nugetDeps` are unset, this script cannot be generated!
+When packaging a new application, you need to fetch and lock its Nuget dependencies. `buildDotnetModule` has two ways of handling this:
+* Using `nugetSha256`. We try to generate a Nix-compatible lockfile at build time, of which you can specify the hash with `nugetSha256`. When you try to build the derivation, everything gets fetched automatically and the expected hash gets printed out. We try this by default when neither `nugetSha256` nor `nugetDeps` are set. This is the recommended way to resolve dependencies. The passthru attribute `nuget-lockfile` is exposed which builds this lockfile for you. The downside of this method is that it only works if no floating versions are requested upstream – otherwise an error will be thrown and you will need to use `nugetDeps` instead.
+* Using `nugetDeps`. This method requires you to manually generate a Nix-compatible lockfile, which has to be checked into source control. You can run `nix-build -A package.fetch-deps` to build a script which generates the lockfile. After running said script you can set the `nugetDeps` attribute to the path of the generated lockfile. Note that if you change any flags affecting the restore process, you will need to regenerate this script. This takes more work to maintain, so you should use `nugetSha256` instead when possible.
+
+Note that both of these methods use the flags and attributes from your derivation, and attempt to mirror the restore process from the package itself. That means that if you for example set `dotnetRestoreFlags`, it will be used both for fetching dependencies and for building the derivation.
+
+If you change the `dotnet-sdk` attribute, or set a flag effecting `dotnet restore`, you will most likely need to regenerate the lockfile.
+
+When updating an existing application, you should *always* regenerate its lockfile.
 
 Here is an example `default.nix`, using some of the previously discussed arguments:
 ```nix
@@ -115,19 +128,21 @@ in buildDotnetModule rec {
   src = ./.;
 
   projectFile = "src/project.sln";
-  nugetDeps = ./deps.nix; # File generated with `nix-build -A package.passthru.fetch-deps`.
+
+  nugetSha256 = "sha256-8FBfEhXmnfk/Y2Cd5jWoKgSS/HbEJyBXV5jOTyR+ft8="; # Generated automatically.
+  nugetDeps = ./deps.nix; # File generated with `nix-build -A package.passthru.fetch-deps`, this is *not* recommanded.
 
   projectReferences = [ referencedProject ]; # `referencedProject` must contain `nupkg` in the folder structure.
 
-  dotnet-sdk = dotnetCorePackages.sdk_3_1;
-  dotnet-runtime = dotnetCorePackages.net_5_0;
-  dotnetFlags = [ "--runtime linux-x64" ];
+  dotnet-sdk = dotnetCorePackages.sdk_7_0;
+  dotnet-runtime = dotnetCorePackages.runtime_7_0;
+  dotnetFlags = [ "--runtime linux-x64" ]; # Note: this usually is not required.
 
   executables = [ "foo" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
   executables = []; # Don't install any executables.
 
   packNupkg = true; # This packs the project as "foo-0.1.nupkg" at `$out/share`.
 
-  runtimeDeps = [ ffmpeg ]; # This will wrap ffmpeg's library path into `LD_LIBRARY_PATH`.
+  runtimeDeps = [ ffmpeg ]; # This will wrap ffmpeg into `LD_LIBRARY_PATH`.
 }
 ```
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index bc50f1bd090c..daf0e91b5fb7 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -1,9 +1,27 @@
-{ lib, stdenvNoCC, linkFarmFromDrvs, callPackage, nuget-to-nix, writeShellScript, makeWrapper, fetchurl, xml2, dotnetCorePackages, dotnetPackages, mkNugetSource, mkNugetDeps, cacert, srcOnly, symlinkJoin, coreutils }:
+{ lib
+, stdenvNoCC
+, linkFarmFromDrvs
+, callPackage
+, nuget-to-nix
+, writeShellScript
+, writeText
+, makeWrapper
+, dotnetCorePackages
+, mkNugetSource
+, mkNugetDeps
+, cacert
+, srcOnly
+, symlinkJoin
+, coreutils
+}:
 
 { name ? "${args.pname}-${args.version}"
 , pname ? name
+, meta ? { platforms = dotnet-sdk.meta.platforms; maintainers = []; }
+
 , enableParallelBuilding ? true
 , doCheck ? false
+
 # Flags to pass to `makeWrapper`. This is done to avoid double wrapping.
 , makeWrapperArgs ? []
 
@@ -30,9 +48,16 @@
 , packNupkg ? false
 # The packages project file, which contains instructions on how to compile it. This can be an array of multiple project files as well.
 , projectFile ? null
-# The NuGet dependency file. This locks all NuGet dependency versions, as otherwise they cannot be deterministically fetched.
-# This can be generated by running the `passthru.fetch-deps` script.
+
+# The hash of the generated nix-based lockfile containing all Nuget dependencies. This depends on no floating version ranges being requested upstream, as we cannot deterministically fetch those.
+# If any floating version is requested, an error will be thrown. Note that this option is mutually exclusive with the `nugetDeps` attribute.
+, nugetSha256 ? null
+# The NuGet dependency file. This locks all NuGet dependency versions, in case they cannot be deterministically fetched.
+# This can be generated by running the `passthru.fetch-deps` script. Note that this option is mutually exclusive with the `nugetSha256` attribute.
 , nugetDeps ? null
+# Don't expose any Nuget source to `dotnet restore`.
+, dontSetNugetSource ? false
+
 # A list of derivations containing nupkg packages for local project references.
 # Referenced derivations can be built with `buildDotnetModule` with `packNupkg=true` flag.
 # Since we are sharing them as nugets they must be added to csproj/fsproj files as `PackageReference` as well.
@@ -66,23 +91,33 @@
 , ... } @ args:
 
 assert projectFile == null -> throw "Defining the `projectFile` attribute is required. This is usually an `.csproj`, or `.sln` file.";
-
-# TODO: Automatically generate a dependency file when a lockfile is present.
-# This file is unfortunately almost never present, as Microsoft recommands not to push this in upstream repositories.
-assert nugetDeps == null -> throw "Defining the `nugetDeps` attribute is required, as to lock the NuGet dependencies. This file can be generated by running the `passthru.fetch-deps` script.";
+assert (nugetDeps != null && nugetSha256 != null) -> throw "The attributes `nugetDeps` and 'nugetSha256' are mutually exclusive!";
 
 let
+  # Nuget packages provided by the SDK, these get excluded from the generated lockfile
+  sdkExclusions = writeText "${dotnet-sdk.name}-exclusions" (lib.concatStringsSep "\n" (dotnet-sdk.passthru.packages { fetchNuGet = attrs: attrs.pname; }));
+
   inherit (callPackage ./hooks {
-    inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType;
-  }) dotnetConfigureHook dotnetBuildHook dotnetCheckHook dotnetInstallHook dotnetFixupHook;
+    inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType dontSetNugetSource;
+  }) dotnetConfigureHook dotnetValidateLockfileHook dotnetBuildHook dotnetCheckHook dotnetInstallHook dotnetFixupHook;
+
+  fetchImpureDeps = callPackage ./fetch-deps.nix {
+    inherit name meta dotnet-sdk nugetSha256 projectFile testProjectFile dotnetFlags dotnetRestoreFlags enableParallelBuilding dotnetValidateLockfileHook sdkExclusions;
+    src = srcOnly args;
+  };
 
   localDeps = if (projectReferences != [])
     then linkFarmFromDrvs "${name}-project-references" projectReferences
     else null;
 
-  _nugetDeps = if lib.isDerivation nugetDeps
-    then nugetDeps
-    else mkNugetDeps { inherit name; nugetDeps = import nugetDeps; };
+  _nugetDeps =
+    let
+      importedDeps = if (nugetDeps == null)
+        then fetchImpureDeps
+        else nugetDeps;
+    in if lib.isDerivation nugetDeps
+      then nugetDeps
+      else mkNugetDeps { inherit name; nugetDeps = import importedDeps; };
 
   # contains the actual package dependencies
   _dependenciesSource = mkNugetSource {
@@ -132,11 +167,10 @@ in stdenvNoCC.mkDerivation (args // {
   dontWrapGApps = args.dontWrapGApps or true;
 
   passthru = {
+    nuget-lockfile = fetchImpureDeps;
     inherit nuget-source;
 
-    fetch-deps = let
-      exclusions = dotnet-sdk.passthru.packages { fetchNuGet = attrs: attrs.pname; };
-    in writeShellScript "fetch-${pname}-deps" ''
+    fetch-deps = writeShellScript "fetch-${pname}-deps" ''
       set -euo pipefail
       export PATH="${lib.makeBinPath [ coreutils dotnet-sdk nuget-to-nix ]}"
 
@@ -168,10 +202,8 @@ in stdenvNoCC.mkDerivation (args // {
           ${lib.optionalString (dotnetFlags != []) (builtins.toString dotnetFlags)}
       done
 
-      echo "${lib.concatStringsSep "\n" exclusions}" > "$HOME/package_exclusions"
-
       echo "Writing lockfile..."
-      nuget-to-nix "$HOME/nuget_pkgs" "$HOME/package_exclusions" > "$deps_file"
+      nuget-to-nix "$HOME/nuget_pkgs" "${sdkExclusions}" > "$deps_file"
       echo "Succesfully wrote lockfile to: $deps_file"
     '';
   } // args.passthru or {};
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
new file mode 100644
index 000000000000..b7a2822e5e45
--- /dev/null
+++ b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
@@ -0,0 +1,73 @@
+{ lib
+, buildDotnetModule
+, dotnetValidateLockfileHook
+, nuget-to-nix
+, nugetSha256
+
+, src
+, name
+, meta
+, dotnet-sdk
+, projectFile
+, testProjectFile
+, dotnetFlags
+, dotnetRestoreFlags
+, enableParallelBuilding
+, sdkExclusions
+} @ args:
+
+buildDotnetModule rec {
+  name = "${args.name}-nuget-lockfile";
+
+  inherit src dotnet-sdk projectFile testProjectFile dotnetFlags dotnetRestoreFlags enableParallelBuilding;
+
+  nativeBuildInputs = [ dotnetValidateLockfileHook ];
+
+  generateLockfile = true;
+  dontSetNugetSource = true;
+  dontDotnetFixup = true;
+
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+  outputHashAlgo = "sha256";
+  outputHashMode = "flat";
+  outputHash = if (nugetSha256 != null)
+    then nugetSha256
+    else ""; # This needs to be set for networking, an empty string prints the "empty hash found" warning
+
+  preConfigure = ''
+    dotnetRestoreFlags+=(
+      --packages "$HOME/nuget-pkgs"
+    )
+
+    echo "Evaluating and fetching Nuget dependencies"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    NUGET_DEPS="$HOME/deps.nix"
+    echo "Writing lockfile..."
+    ${nuget-to-nix}/bin/nuget-to-nix "$HOME/nuget-pkgs" "${sdkExclusions}" > "$NUGET_DEPS"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp "$NUGET_DEPS" $out
+    echo "Installed lockfile to: $out"
+
+    runHook postInstall
+  '';
+
+  # This is the last phase that runs before we error out about the hash being wrong
+  postFixup = lib.optionalString (nugetSha256 == null) ''
+    echo "Please set nugetSha256 to the hash below!"
+  '';
+
+  meta = {
+    description = "A lockfile containing the Nuget dependencies for ${name}";
+    inherit (args.meta) maintainers platforms;
+  };
+}
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
index 1cc88602ff4c..fffe829ecb84 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
@@ -2,6 +2,7 @@
 , callPackage
 , makeSetupHook
 , makeWrapper
+, jq
 , dotnet-sdk
 , dotnet-test-sdk
 , disabledTests
@@ -9,6 +10,7 @@
 , dotnet-runtime
 , runtimeDeps
 , buildType
+, dontSetNugetSource
 }:
 
 let
@@ -18,12 +20,18 @@ in
   dotnetConfigureHook = callPackage ({ }:
     makeSetupHook {
       name = "dotnet-configure-hook";
-      deps = [ dotnet-sdk nuget-source ];
+      deps = [ dotnet-sdk ];
       substitutions = {
-        nugetSource = nuget-source;
+        nugetSource = lib.optional (!dontSetNugetSource) nuget-source;
       };
     } ./dotnet-configure-hook.sh) { };
 
+  dotnetValidateLockfileHook = callPackage ({ }:
+    makeSetupHook {
+      name = "dotnet-validate-lockfile-hook";
+      deps = [ jq ];
+    } ./dotnet-validate-lockfile.sh) { };
+
   dotnetBuildHook = callPackage ({ }:
     makeSetupHook {
       name = "dotnet-build-hook";
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index 3e8c14189500..d62102222265 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -13,12 +13,22 @@ dotnetConfigureHook() {
         parallelFlag="--disable-parallel"
     fi
 
+    if [ -z "${dontSetNugetSource-}" ]; then
+        nugetSourceFlag="--source @nugetSource@/lib"
+    fi
+
+    if [ "${generateLockfile-}" ]; then
+        lockfilePath="$HOME/lockfile.json"
+        lockfileFlag="--use-lock-file --lock-file-path ${lockfilePath}"
+    fi
+
     for project in ${projectFile[@]} ${testProjectFile[@]}; do
         env \
             dotnet restore "$project" \
                 -p:ContinuousIntegrationBuild=true \
                 -p:Deterministic=true \
-                --source "@nugetSource@/lib" \
+                ${nugetSourceFlag-} \
+                ${lockfileFlag-} \
                 ${parallelFlag-} \
                 ${dotnetRestoreFlags[@]} \
                 ${dotnetFlags[@]}
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh
new file mode 100644
index 000000000000..cc28f90c2cb1
--- /dev/null
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh
@@ -0,0 +1,67 @@
+# Validate a lockfile does not depend on any floating Nuget dependencies
+# Note that all ranges other than floating resolve to the lowest available version by default
+# See https://docs.microsoft.com/en-us/nuget/concepts/package-versioning#version-ranges for more information
+dotnetValidateLockfileHook() {
+    echo "Executing dotnetValidateLockfileHook"
+
+    if [[ ! -f "${lockfilePath-}" ]]; then
+        echo "Could not locate the lockfile! Consider setting \"dontDotnetValidateLockfile\""
+        exit 1
+    fi
+
+    lockfileVersion="$(jq ".version" < "${lockfilePath}")"
+
+    if (( "${lockfileVersion}" != 1 && "${lockfileVersion}" != 2 )); then
+        echo "error: unsupported lockfile version: ${lockfileVersion}"
+        exit 1
+    fi
+
+    # An array of most dependencies and their versions.
+    depsWithVersions="$(jq -rc '
+        # Direct dependencies. This only includes entries with requested version ranges
+        [ .dependencies[] | with_entries(select(.value | has("requested"))) | to_entries[] | {
+            "name": .key, # Name of dependency
+            "version": .value.requested # Requested version range
+        # Dependencies of dependencies. Includes all of them, as requested ranges are not marked
+        }] + [ .dependencies[] | with_entries(select(.value | has("dependencies"))) | .[].dependencies | to_entries[] | {
+            "name": .key, # Name of dependency
+            "version": .value # Version, this can either be a range or an exact match
+        }]
+    ' < "${lockfilePath}")"
+
+    depsLength="$(jq -rc 'length' <<< "${depsWithVersions}")"
+    lockfileErrors=()
+
+    i=0
+    while (( "$i" < "${depsLength}" )); do
+        depName="$(jq -rc --arg i "$i" '.[($i | tonumber)] | .name' <<< "${depsWithVersions}")"
+        depVersion="$(jq -rc --arg i "$i" '.[($i | tonumber)] | .version' <<< "${depsWithVersions}")"
+
+        # Check if the version range is floating
+        if [[ "${depVersion}" = *"*"* ]]; then
+            lockfileErrors+=("Package \"${depName}\" requested floating version range \"${depVersion}\"")
+        fi
+
+        i=$(( i + 1 ))
+    done
+    unset i
+
+    if (( "${#lockfileErrors[@]}" > 0 )); then
+        echo "Attempted to fetch unstable NuGet dependency version(s):"
+
+        for error in "${lockfileErrors[@]}"; do
+            echo "  ${error}"
+        done
+
+        echo "This project uses unstable version range(s) for its Nuget dependencies, which we cannot deterministically fetch."
+        echo "Please set the \"nugetDeps\" attribute to a lockfile generated with the \"passthru.fetch-deps\" script to ensure all dependencies are locked."
+        exit 1
+    fi
+
+    echo "succesfully validated lockfile"
+    echo "Finished dotnetValidateLockfileHook"
+}
+
+if [[ -z "${dontDotnetValidateLockfile-}" && -z "${postConfigure-}" ]]; then
+    postConfigure=dotnetValidateLockfileHook
+fi
