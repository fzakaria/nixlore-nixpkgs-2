From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] dotnetCorePackages.hello: add sdk console template as a package
Date: Thu, 08 Sep 2022 13:05:51 +0000
Message-ID: <190330.patch.524e761e21f8@nixpkgs.nixlore.dev>
In-Reply-To: <190330@nixpkgs.nixlore.dev>
References: <190330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190330/commits/524e761e21f8470aa8424ee1dfd67302196a2ee6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix |  2 ++
 .../compilers/dotnet/hello/default.nix        | 30 +++++++++++++++++++
 .../compilers/dotnet/hello/deps.nix           |  2 ++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/compilers/dotnet/hello/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/hello/deps.nix

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 394106793ef8..b34d85ff601a 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -58,4 +58,6 @@ rec {
     libraryFramework = "netstandard2.0";
     testFramework = "net5.0";
   };
+
+  hello = callPackage ./hello {};
 } // dotnet_3_1 // dotnet_5_0 // dotnet_6_0 // dotnet_7_0
diff --git a/pkgs/development/compilers/dotnet/hello/default.nix b/pkgs/development/compilers/dotnet/hello/default.nix
new file mode 100644
index 000000000000..10a3057d922b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/hello/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, buildDotnetModule
+, dotnet-sdk
+}: let finalPackage = buildDotnetModule {
+  name = "dotnet-console-template";
+
+  nativeBuildInputs = [ dotnet-sdk ];
+
+  unpackPhase = ''
+    dotnet new console -n hello
+    rm -fr hello/obj
+  '';
+
+  sourceRoot = "hello";
+
+  nugetDeps = ./deps.nix;
+
+  projectFile = "hello.csproj";
+
+  passthru.tests = {
+    smoke-test = stdenv.mkDerivation {
+      name = "dotnet-console-template-test";
+      nativeBuildInputs = [ finalPackage ];
+      buildCommand = ''
+        output=$(hello)
+        [ "$output" = "Hello, World!" ] && touch "$out"
+      '';
+    };
+  };
+}; in finalPackage
diff --git a/pkgs/development/compilers/dotnet/hello/deps.nix b/pkgs/development/compilers/dotnet/hello/deps.nix
new file mode 100644
index 000000000000..a843945e72d9
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/hello/deps.nix
@@ -0,0 +1,2 @@
+{ fetchNuGet }: [
+]
