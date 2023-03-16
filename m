From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fable: init at 4.1.4
Date: Thu, 16 Mar 2023 07:01:15 +0000
Message-ID: <221437.patch.e2c06493ddd9@nixpkgs.nixlore.dev>
In-Reply-To: <221437@nixpkgs.nixlore.dev>
References: <221437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221437/commits/e2c06493ddd975806c34419bb3e804c1658e33a8
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fable/default.nix | 53 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/fable/default.nix

diff --git a/pkgs/development/tools/fable/default.nix b/pkgs/development/tools/fable/default.nix
new file mode 100644
index 000000000000..87a44bfe2bd1
--- /dev/null
+++ b/pkgs/development/tools/fable/default.nix
@@ -0,0 +1,53 @@
+# copied from fsautocomplete until https://github.com/NixOS/nixpkgs/issues/216285 is resolved
+{ buildDotnetModule, mkNugetDeps, emptyFile, lib, dotnet-sdk }:
+let
+  fable = buildDotnetModule rec {
+    pname = "fable";
+    version = "4.1.4";
+    inherit dotnet-sdk;
+    nugetDeps = mkNugetDeps {
+      name = pname;
+      nugetDeps = { fetchNuGet }: [
+        (fetchNuGet { inherit pname version; sha256 = "sha256-9wMQj4+xmAprt80slet2wUW93fRyEhOhhNVGYbWGS3Y="; })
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
+          <add key="nugetSource" value="${fable.passthru.nuget-source}/lib" />
+        </packageSources>
+      </configuration>
+      EOF
+    '';
+
+    executables = ".dotnet/tools/${pname}";
+    buildPhase = ''
+      #set env variable to install tool where fixupHook will be able to find it
+      export DOTNET_CLI_HOME=$out/lib/${pname}
+      dotnet tool install --configfile ./NuGet.config --global ${pname} --version ${version}
+
+      cd $out
+      #removing text files that contains nix store paths to temp nuget sources we made
+      find . -name 'project.assets.json' -delete
+      find . -name '.nupkg.metadata' -delete
+    '';
+
+    meta = with lib; {
+      description = "Fable is an F# to JavaScript compiler";
+      homepage = "https://github.com/fable-compiler/fable";
+      changelog = "https://github.com/fable-compiler/fable/releases/tag/v${version}";
+      license = licenses.mit;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ anpin ];
+    };
+  };
+in
+fable
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5aedc5ae29a1..daeb97031d5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40490,6 +40490,8 @@ with pkgs;
 
   fsautocomplete = callPackage ../development/tools/fsautocomplete { };
 
+  fable = callPackage ../development/tools/fable { };
+
   omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
 
   wasmtime = callPackage ../development/interpreters/wasmtime {
