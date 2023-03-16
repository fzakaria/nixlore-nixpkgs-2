From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fsautocomplete: init at 0.58.2
Date: Thu, 16 Mar 2023 06:57:25 +0000
Message-ID: <221436.patch.957601c3979e@nixpkgs.nixlore.dev>
In-Reply-To: <221436@nixpkgs.nixlore.dev>
References: <221436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221436/commits/957601c3979e089f6821941dad9df21fb85d73e7
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dotnet.section.md    |  1 +
 .../dotnet/build-dotnet-module/default.nix    |  6 ++-
 .../build-dotnet-module/hooks/default.nix     |  6 ++-
 .../tools/fsautocomplete/default.nix          | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 64 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/tools/fsautocomplete/default.nix

diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index b6a622875a76..2eb6a78f56a0 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -105,6 +105,7 @@ To package Dotnet applications, you can use `buildDotnetModule`. This has simila
      <ProjectReference Include="../foo/bar.fsproj" />
      <PackageReference Include="bar" Version="*" Condition=" '$(ContinuousIntegrationBuild)'=='true' "/>
   ```
+* `useSdkAsRuntime` can be used to link full dotnet sdk into result package, which is required for dotnet tools.
 * `executables` is used to specify which executables get wrapped to `$out/bin`, relative to `$out/lib/$pname`. If this is unset, all executables generated will get installed. If you do not want to install any, set this to `[]`. This gets done in the `preFixup` phase.
 * `runtimeDeps` is used to wrap libraries into `LD_LIBRARY_PATH`. This is how dotnet usually handles runtime dependencies.
 * `buildType` is used to change the type of build. Possible values are `Release`, `Debug`, etc. By default, this is set to `Release`.
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 07e62835956f..a96efd1c04b2 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -36,6 +36,8 @@
 
   # The path to publish the project to. When unset, the directory "$out/lib/$pname" is used.
 , installPath ? null
+  # Use full dotnet sdk at runtime intead of just the runtime.
+, useSdkAsRuntime ? false
   # The binaries that should get installed to `$out/bin`, relative to `$out/lib/$pname/`. These get wrapped accordingly.
   # Unfortunately, dotnet has no method for doing this automatically.
   # If unset, all executables in the projects root will get installed. This may cause bloat!
@@ -92,7 +94,7 @@ let
     else dotnet-sdk.meta.platforms;
 
   inherit (callPackage ./hooks {
-    inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType;
+    inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType useSdkAsRuntime;
     runtimeId =
       if runtimeId != null
       then runtimeId
@@ -152,6 +154,8 @@ stdenvNoCC.mkDerivation (args // {
     "--prefix LD_LIBRARY_PATH : ${dotnet-sdk.icu}/lib"
   ];
 
+  useSdkAsRuntime = useSdkAsRuntime;
+
   # Stripping breaks the executable
   dontStrip = args.dontStrip or true;
 
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
index a72f0291a872..24ab027f0351 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
@@ -10,6 +10,7 @@
 , runtimeDeps
 , buildType
 , runtimeId
+, useSdkAsRuntime
 }:
 assert (builtins.isString runtimeId);
 
@@ -61,11 +62,12 @@ in
     } ./dotnet-install-hook.sh) { };
 
   dotnetFixupHook = callPackage ({ }:
+    let dep = if useSdkAsRuntime then dotnet-sdk else dotnet-runtime; in
     makeSetupHook {
       name = "dotnet-fixup-hook";
-      propagatedBuildInputs = [ dotnet-runtime ];
+      propagatedBuildInputs = [ dep ];
       substitutions = {
-        dotnetRuntime = dotnet-runtime;
+        dotnetRuntime = dep;
         runtimeDeps = libraryPath;
       };
     } ./dotnet-fixup-hook.sh) { };
diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
new file mode 100644
index 000000000000..cf4365ebc3f8
--- /dev/null
+++ b/pkgs/development/tools/fsautocomplete/default.nix
@@ -0,0 +1,52 @@
+{ buildDotnetModule, mkNugetDeps, emptyFile, lib, dotnet-sdk }:
+let
+  fsautocomplete = buildDotnetModule rec {
+    pname = "fsautocomplete";
+    version = "0.58.2";
+    inherit dotnet-sdk;
+    nugetDeps = mkNugetDeps {
+      name = pname;
+      nugetDeps = { fetchNuGet }: [
+        (fetchNuGet { inherit pname version; sha256 = "sha256-xZFTxdD4ma5IlPZNqOSwJv/1ixicm21FY+WVS574QiI="; })
+      ];
+    };
+    dontUnpack = true;
+    dontInstall = true;
+    useSdkAsRuntime = true;
+    configurePhase = ''
+      # Generate a NuGet.config file to make sure everything,
+      # including things like <Sdk /> dependencies, is restored from the proper source
+      cat <<EOF > "./NuGet.config"
+      <?xml version="1.0" encoding="utf-8"?>
+      <configuration>
+        <packageSources>
+          <clear />
+          <add key="nugetSource" value="${fsautocomplete.passthru.nuget-source}/lib" />
+        </packageSources>
+      </configuration>
+      EOF
+    '';
+
+    executables = ".dotnet/tools/${pname}";
+    buildPhase = ''
+      #set env variable to install tool where fixupHook will be able to find it
+      export DOTNET_CLI_HOME=$out/lib/${pname}
+      dotnet tool install --configfile ./NuGet.config --global ${pname}
+
+      cd $out
+      #removing text files that contains nix store paths to temp nuget sources we made
+      find . -name 'project.assets.json' -delete
+      find . -name '.nupkg.metadata' -delete
+    '';
+
+    meta = with lib; {
+      description = "The FsAutoComplete project (FSAC) provides a backend service for rich editing or intellisense features for editors.";
+      homepage = "https://github.com/fsharp/FsAutoComplete";
+      changelog = "https://github.com/fsharp/FsAutoComplete/releases/tag/v${version}";
+      license = licenses.asl20;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ gbtb ];
+    };
+  };
+in
+fsautocomplete
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bcc2d038a37..5aedc5ae29a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40488,6 +40488,8 @@ with pkgs;
     stdenv = crossLibcStdenv;
   };
 
+  fsautocomplete = callPackage ../development/tools/fsautocomplete { };
+
   omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
 
   wasmtime = callPackage ../development/interpreters/wasmtime {
