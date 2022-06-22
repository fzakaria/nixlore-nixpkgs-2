From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDotnetModule: add passthru.fetch-deps-impure
Date: Wed, 22 Jun 2022 16:02:22 +0000
Message-ID: <178589.patch.ce04d7e29de3@nixpkgs.nixlore.dev>
In-Reply-To: <178589@nixpkgs.nixlore.dev>
References: <178589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178589/commits/ce04d7e29de3c62cd632d58e7b2330412a4e7dbc
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A derivation which fetches the dependencies and writes a lockfile to use for "nugetDeps".
This is preferable over passthru.fetch-deps as it mimics the behavior of `dotnet restore` used in the parent derivation.
Note that this process requires networking, so the sandbox must be disabled with "--option sandbox false".
---
 doc/languages-frameworks/dotnet.section.md    |   8 +-
 .../dotnet/build-dotnet-module/default.nix    | 161 +++++++++++-------
 .../dotnet/build-dotnet-module/fetch-deps.nix |  54 ++++++
 .../hooks/dotnet-configure-hook.sh            |   6 +-
 4 files changed, 164 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix

diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index 408446674e90..198a297ac5a6 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -99,9 +99,11 @@ To package Dotnet applications, you can use `buildDotnetModule`. This has simila
 * `dotnetPackFlags` can be used to pass flags to `dotnet pack`. Used only if `packNupkg` is set to `true`.
 * `dotnetFlags` can be used to pass flags to all of the above phases.
 
-When packaging a new application, you need to fetch it's dependencies. You can set `nugetDeps` to an empty string to make the derivation temporarily evaluate, and then run `nix-build -A package.passthru.fetch-deps` to generate it's dependency fetching script. After running the script, you should have the location of the generated lockfile printed to the console. This can be copied to a stable directory. Note that if either `projectFile` or `nugetDeps` are unset, this script cannot be generated!
+When packaging a new application, you need to fetch it's nuget dependencies. You can run `nix-build -A attrpath.passthru.fetch-deps-impure --option sandbox false` to generate it's dependency lockfile. The contents of the `result` symlink this creates can be copied to a stable directory, and `nugetDeps` will need to be set to its path. Note that this process requires networking, so the sandbox must be disabled.
 
-Here is an example `default.nix`, using some of the previously discussed arguments:
+If you would rather build the lockfile without an impure derivation, you can generate a bash script with `nix-build -A attrpath.passthru.fetch-deps` which will generate the lockfile as well. Note that `fetch-deps-impure` is preferred as it mimics the behaviour of `dotnet restore` used in the parent derivation, while `fetch-deps` does not. Note that if either `projectFile` or `nugetDeps` are unset this script cannot be generated.
+
+Here is an example `default.nix` using some of the previously discussed arguments:
 ```nix
 { lib, buildDotnetModule, dotnetCorePackages, ffmpeg }:
 
@@ -119,7 +121,7 @@ in buildDotnetModule rec {
   projectReferences = [ referencedProject ]; # `referencedProject` must contain `nupkg` in the folder structure.
 
   dotnet-sdk = dotnetCorePackages.sdk_3_1;
-  dotnet-runtime = dotnetCorePackages.net_5_0;
+  dotnet-runtime = dotnetCorePackages.runtime_3_1;
   dotnetFlags = [ "--runtime linux-x64" ];
 
   executables = [ "foo" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index a689cbcfb68e..adc279888263 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -1,95 +1,126 @@
-{ lib, stdenvNoCC, linkFarmFromDrvs, callPackage, nuget-to-nix, writeScript, makeWrapper, fetchurl, xml2, dotnetCorePackages, dotnetPackages, mkNugetSource, mkNugetDeps, cacert, srcOnly }:
+{ lib
+, stdenvNoCC
+, callPackage
+, mkNugetSource
+, mkNugetDeps
+, nuget-to-nix
+, srcOnly
+, makeWrapper
+, linkFarmFromDrvs
+, writeScript
+, fetchurl
+, xml2
+, cacert
+, dotnetCorePackages
+, dotnetPackages
+}:
 
 { name ? "${args.pname}-${args.version}"
 , pname ? name
+, meta ? { }
+, src
+
 , enableParallelBuilding ? true
 , doCheck ? false
-# Flags to pass to `makeWrapper`. This is done to avoid double wrapping.
-, makeWrapperArgs ? []
-
-# Flags to pass to `dotnet restore`.
-, dotnetRestoreFlags ? []
-# Flags to pass to `dotnet build`.
-, dotnetBuildFlags ? []
-# Flags to pass to `dotnet test`, if running tests is enabled.
-, dotnetTestFlags ? []
-# Flags to pass to `dotnet install`.
-, dotnetInstallFlags ? []
-# Flags to pass to `dotnet pack`.
-, dotnetPackFlags ? []
-# Flags to pass to dotnet in all phases.
-, dotnetFlags ? []
-
-# The path to publish the project to. When unset, the directory "$out/lib/$pname" is used.
+  # Flags to pass to `makeWrapper`. This is done to avoid double wrapping.
+, makeWrapperArgs ? [ ]
+
+  # Flags to pass to `dotnet restore`.
+, dotnetRestoreFlags ? [ ]
+  # Flags to pass to `dotnet build`.
+, dotnetBuildFlags ? [ ]
+  # Flags to pass to `dotnet test`, if running tests is enabled.
+, dotnetTestFlags ? [ ]
+  # Flags to pass to `dotnet install`.
+, dotnetInstallFlags ? [ ]
+  # Flags to pass to `dotnet pack`.
+, dotnetPackFlags ? [ ]
+  # Flags to pass to dotnet in all phases.
+, dotnetFlags ? [ ]
+
+  # The path to publish the project to. When unset, the directory "$out/lib/$pname" is used.
 , installPath ? null
-# The binaries that should get installed to `$out/bin`, relative to `$out/lib/$pname/`. These get wrapped accordingly.
-# Unfortunately, dotnet has no method for doing this automatically.
-# If unset, all executables in the projects root will get installed. This may cause bloat!
+  # The binaries that should get installed to `$out/bin`, relative to `$out/lib/$pname/`. These get wrapped accordingly.
+  # Unfortunately, dotnet has no method for doing this automatically.
+  # If unset, all executables in the projects root will get installed. This may cause bloat!
 , executables ? null
-# Packs a project as a `nupkg`, and installs it to `$out/share`. If set to `true`, the derivation can be used as a dependency for another dotnet project by adding it to `projectReferences`.
+  # Packs a project as a `nupkg`, and installs it to `$out/share`. If set to `true`, the derivation can be used as a dependency for another dotnet project by adding it to `projectReferences`.
 , packNupkg ? false
-# The packages project file, which contains instructions on how to compile it. This can be an array of multiple project files as well.
+  # The packages project file, which contains instructions on how to compile it. This can be an array of multiple project files as well.
 , projectFile ? null
-# The NuGet dependency file. This locks all NuGet dependency versions, as otherwise they cannot be deterministically fetched.
-# This can be generated by running the `passthru.fetch-deps` script.
+  # The NuGet dependency file. This locks all NuGet dependency versions, as otherwise they cannot be deterministically fetched.
+  # This can be generated by running the `passthru.fetch-deps` script.
 , nugetDeps ? null
-# A list of derivations containing nupkg packages for local project references.
-# Referenced derivations can be built with `buildDotnetModule` with `packNupkg=true` flag.
-# Since we are sharing them as nugets they must be added to csproj/fsproj files as `PackageReference` as well.
-# For example, your project has a local dependency:
-#     <ProjectReference Include="../foo/bar.fsproj" />
-# To enable discovery through `projectReferences` you would need to add a line:
-#     <ProjectReference Include="../foo/bar.fsproj" />
-#     <PackageReference Include="bar" Version="*" Condition=" '$(ContinuousIntegrationBuild)'=='true' "/>
-, projectReferences ? []
-# Libraries that need to be available at runtime should be passed through this.
-# These get wrapped into `LD_LIBRARY_PATH`.
-, runtimeDeps ? []
-
-# Tests to disable. This gets passed to `dotnet test --filter "FullyQualifiedName!={}"`, to ensure compatibility with all frameworks.
-# See https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-test#filter-option-details for more details.
-, disabledTests ? []
-# The project file to run unit tests against. This is usually referenced in the regular project file, but sometimes it needs to be manually set.
-# It gets restored and build, but not installed. You may need to regenerate your nuget lockfile after setting this.
+  # A list of derivations containing nupkg packages for local project references.
+  # Referenced derivations can be built with `buildDotnetModule` with `packNupkg=true` flag.
+  # Since we are sharing them as nugets they must be added to csproj/fsproj files as `PackageReference` as well.
+  # For example, your project has a local dependency:
+  #     <ProjectReference Include="../foo/bar.fsproj" />
+  # To enable discovery through `projectReferences` you would need to add a line:
+  #     <ProjectReference Include="../foo/bar.fsproj" />
+  #     <PackageReference Include="bar" Version="*" Condition=" '$(ContinuousIntegrationBuild)'=='true' "/>
+, projectReferences ? [ ]
+  # Libraries that need to be available at runtime should be passed through this.
+  # These get wrapped into `LD_LIBRARY_PATH`.
+, runtimeDeps ? [ ]
+
+  # Tests to disable. This gets passed to `dotnet test --filter "FullyQualifiedName!={}"`, to ensure compatibility with all frameworks.
+  # See https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-test#filter-option-details for more details.
+, disabledTests ? [ ]
+  # The project file to run unit tests against. This is usually referenced in the regular project file, but sometimes it needs to be manually set.
+  # It gets restored and build, but not installed. You may need to regenerate your nuget lockfile after setting this.
 , testProjectFile ? ""
 
-# The type of build to perform. This is passed to `dotnet` with the `--configuration` flag. Possible values are `Release`, `Debug`, etc.
+  # The type of build to perform. This is passed to `dotnet` with the `--configuration` flag. Possible values are `Release`, `Debug`, etc.
 , buildType ? "Release"
-# The dotnet SDK to use.
+  # The dotnet SDK to use.
 , dotnet-sdk ? dotnetCorePackages.sdk_6_0
-# The dotnet runtime to use.
+  # The dotnet runtime to use.
 , dotnet-runtime ? dotnetCorePackages.runtime_6_0
-# The dotnet SDK to run tests against. This can differentiate from the SDK compiled against.
+  # The dotnet SDK to run tests against. This can differentiate from the SDK compiled against.
 , dotnet-test-sdk ? dotnet-sdk
-, ... } @ args:
+
+  # Dont set the Nuget source when running `dotnet configure`, this is used for generating the nuget lockfile.
+, dontDotnetSetNugetSource ? false
+, ...
+} @ args:
 
 assert projectFile == null -> throw "Defining the `projectFile` attribute is required. This is usually an `.csproj`, or `.sln` file.";
 
 # TODO: Automatically generate a dependency file when a lockfile is present.
 # This file is unfortunately almost never present, as Microsoft recommands not to push this in upstream repositories.
-assert nugetDeps == null -> throw "Defining the `nugetDeps` attribute is required, as to lock the NuGet dependencies. This file can be generated by running the `passthru.fetch-deps` script.";
+assert (nugetDeps == null && !dontDotnetSetNugetSource) -> throw "Defining the `nugetDeps` attribute is required, as to lock the NuGet dependencies. This file can be generated by running the `passthru.fetch-deps` script.";
 
 let
   inherit (callPackage ./hooks {
     inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType;
   }) dotnetConfigureHook dotnetBuildHook dotnetCheckHook dotnetInstallHook dotnetFixupHook;
 
-  localDeps = if (projectReferences != [])
+  localDeps =
+    if (projectReferences != [ ])
     then linkFarmFromDrvs "${name}-project-references" projectReferences
     else null;
 
-  _nugetDeps = if lib.isDerivation nugetDeps
+  _nugetDeps = lib.optionals (!dontDotnetSetNugetSource)
+    (if lib.isDerivation nugetDeps
     then nugetDeps
-    else mkNugetDeps { inherit name; nugetDeps = import nugetDeps; };
-
-  nuget-source = mkNugetSource {
-    name = "${name}-nuget-source";
-    description = "A Nuget source with the dependencies for ${name}";
-    deps = [ _nugetDeps ] ++ lib.optional (localDeps != null) localDeps;
+    else mkNugetDeps { inherit name; nugetDeps = import nugetDeps; });
+
+  nuget-source = lib.optionals (!dontDotnetSetNugetSource)
+    (mkNugetSource
+      {
+        name = "${name}-nuget-source";
+        description = "A Nuget source with the dependencies for ${name}";
+        deps = [ _nugetDeps ] ++ lib.optional (localDeps != null) localDeps;
+      });
+
+  fetch-deps-impure = callPackage ./fetch-deps.nix {
+    inherit name src meta dotnet-sdk projectFile testProjectFile dotnetFlags dotnetRestoreFlags enableParallelBuilding;
   };
 
-in stdenvNoCC.mkDerivation (args // {
-  nativeBuildInputs = args.nativeBuildInputs or [] ++ [
+in
+stdenvNoCC.mkDerivation (args // {
+  nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
     dotnetConfigureHook
     dotnetBuildHook
     dotnetCheckHook
@@ -110,12 +141,15 @@ in stdenvNoCC.mkDerivation (args // {
   passthru = {
     inherit nuget-source;
 
+    # A script which fetches the dependencies and generates a lockfile for "nugetDeps".
     fetch-deps = writeScript "fetch-${pname}-deps" ''
       set -euo pipefail
       cd "$(dirname "''${BASH_SOURCE[0]}")"
 
       export HOME=$(mktemp -d)
       deps_file="/tmp/${pname}-deps.nix"
+      echo "# This file was automatically generated by a script created with \"nix-build -A attrpath.passthru.fetch-deps\". Please do not manually modify it, your changes might get overwritten.
+      " > $deps_file
 
       store_src="${srcOnly args}"
       src="$(mktemp -d /tmp/${pname}.XXX)"
@@ -141,8 +175,13 @@ in stdenvNoCC.mkDerivation (args // {
       done
 
       echo "Writing lockfile..."
-      ${nuget-to-nix}/bin/nuget-to-nix "$HOME/nuget_pkgs" > "$deps_file"
+      ${nuget-to-nix}/bin/nuget-to-nix "$HOME/nuget_pkgs" >> "$deps_file"
       echo "Succesfully wrote lockfile to: $deps_file"
     '';
-  } // args.passthru or {};
+
+    # A derivation which fetches the dependencies and writes a lockfile to use for "nugetDeps".
+    # This is preferable over passthru.fetch-deps as it mimics the behavior of `dotnet restore` used in the parent derivation.
+    # Note that this process requires networking, so the sandbox must be disabled with "--option sandbox false".
+    inherit fetch-deps-impure;
+  } // args.passthru or { };
 })
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
new file mode 100644
index 000000000000..7b19c7c4859d
--- /dev/null
+++ b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildDotnetModule
+, nuget-to-nix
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
+} @ args:
+
+buildDotnetModule rec {
+  name = "${args.name}-nuget-lockfile";
+  dontDotnetSetNugetSource = true;
+  dontDotnetFixup = true;
+
+  inherit src dotnet-sdk projectFile testProjectFile dotnetFlags dotnetRestoreFlags enableParallelBuilding;
+
+  preConfigure = ''
+    export PACKAGE_DIR=$(mktemp -d)
+
+    dotnetRestoreFlags+=(
+      --packages "$PACKAGE_DIR/nuget_pkgs"
+    )
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    deps_file="$PACKAGE_DIR/deps.nix"
+
+    echo "Writing lockfile..."
+    ${nuget-to-nix}/bin/nuget-to-nix "$PACKAGE_DIR/nuget_pkgs" > "$deps_file"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    echo "# This file was automatically generated by \"nix-build -A attrpath.passthru.fetch-deps-impure --option sandbox false\". Please do not manually modify it, your changes might get overwritten.
+
+    $(cat ''${deps_file})" > $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A lockfile containing the Nuget dependencies for ${name}";
+  } // args.meta;
+}
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index 1686c15d2693..f11f0fd54160 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -13,12 +13,16 @@ dotnetConfigureHook() {
         parallelFlag="--disable-parallel"
     fi
 
+    if [ -z "${dontDotnetSetNugetSource}" ]; then
+        nugetSourceFlag="--source \"@nugetSource@/lib\""
+    fi
+
     for project in ${projectFile[@]} ${testProjectFile[@]}; do
         env \
             dotnet restore "$project" \
                 -p:ContinuousIntegrationBuild=true \
                 -p:Deterministic=true \
-                --source "@nugetSource@/lib" \
+                ${nugetSourceFlag-} \
                 ${parallelFlag-} \
                 ${dotnetRestoreFlags[@]} \
                 ${dotnetFlags[@]}
