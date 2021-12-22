From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreclr: remove from nixpkgs
Date: Wed, 22 Dec 2021 17:06:07 +0000
Message-ID: <151788.patch.830c576ad453@nixpkgs.nixlore.dev>
In-Reply-To: <151788@nixpkgs.nixlore.dev>
References: <151788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151788/commits/830c576ad453795dad1e1f019b908c0ed02b7cf4
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has been broken for a year and half
---
 .../development/compilers/coreclr/default.nix | 100 ------------------
 .../azure-functions-core-tools/default.nix    |   1 -
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 4 files changed, 1 insertion(+), 103 deletions(-)
 delete mode 100644 pkgs/development/compilers/coreclr/default.nix

diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
deleted file mode 100644
index f38a38059624..000000000000
--- a/pkgs/development/compilers/coreclr/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{ config, lib, stdenv
-, fetchFromGitHub
-, fetchpatch
-, which
-, cmake
-, llvmPackages
-, libunwind
-, gettext
-, openssl
-, python2
-, icu
-, lttng-ust
-, liburcu
-, libuuid
-, libkrb5
-, debug ? config.coreclr.debug or false
-}:
-
-stdenv.mkDerivation rec {
-  pname = "coreclr";
-  version = "2.0.7";
-
-  src = fetchFromGitHub {
-    owner  = "dotnet";
-    repo   = "coreclr";
-    rev    = "v${version}";
-    sha256 = "0pzkrfgqywhpijbx7j1v4lxa6270h6whymb64jdkp7yj56ipqh2n";
-  };
-
-  patches = [
-    (fetchpatch {
-      # glibc 2.26
-      url = "https://github.com/dotnet/coreclr/commit/a8f83b615708c529b112898e7d2fbc3f618b26ee.patch";
-      sha256 = "047ph5gip4z2h7liwdxsmpnlaq0sd3hliaw4nyqjp647m80g3ffq";
-    })
-    (fetchpatch {
-      # clang 5
-      url = "https://github.com/dotnet/coreclr/commit/9b22e1a767dee38f351001c5601f56d78766a43e.patch";
-      sha256 = "1w1lxw5ryvhq8m5m0kv880c4bh6y9xdgypkr76sqbh3v568yghzg";
-    })
-  ];
-
-  nativeBuildInputs = [
-    which
-    cmake
-    llvmPackages.clang
-  ];
-
-  buildInputs = [
-    llvmPackages.llvm
-    llvmPackages.lldb
-    libunwind
-    gettext
-    openssl
-    python2
-    icu
-    lttng-ust
-    liburcu
-    libuuid
-    libkrb5
-  ];
-
-  configurePhase = ''
-    # override to avoid cmake running
-    patchShebangs .
-  '';
-
-  BuildArch = if stdenv.is64bit then "x64" else "x86";
-  BuildType = if debug then "Debug" else "Release";
-
-  hardeningDisable = [
-    "strictoverflow"
-    "format"
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    # disable -Werror which can potentially breaks with every compiler upgrade
-    ./build.sh $BuildArch $BuildType cmakeargs "-DCLR_CMAKE_WARNINGS_ARE_ERRORS=OFF"
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/dotnet $out/bin
-    cp -r bin/Product/Linux.$BuildArch.$BuildType/* $out/share/dotnet
-    for cmd in coreconsole corerun createdump crossgen ilasm ildasm mcs superpmi; do
-      ln -s $out/share/dotnet/$cmd $out/bin/$cmd
-    done
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/dotnet/core/";
-    description = ".NET is a general purpose development platform";
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ kuznero ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index 55720d283110..d201c64f0834 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -11,7 +11,6 @@
 , libuuid
 , dotnetbuildhelpers
 , dotnetCorePackages
-, coreclr
 , openssl
 }:
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 897005fecaeb..2bdbe0c6cb29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -188,6 +188,7 @@ mapAliases ({
   corsmisc = throw "corsmisc has been removed (upstream is gone)"; # Added 2022-01-24
   couchdb = throw "couchdb was removed from nixpkgs, use couchdb3 instead"; # Added 2021-03-03
   couchdb2 = throw "couchdb2 was removed from nixpkgs, use couchdb3 instead"; # Added 2021-03-03
+  coreclr = throw "coreclr has been removed from nixpkgs, use dotnet-sdk instead"; # added 2022-06-12
   cpp-gsl = throw "'cpp-gsl' has been renamed to/replaced by 'microsoft_gsl'"; # Converted to throw 2022-02-22
   cpp_ethereum = throw "cpp_ethereum has been removed; abandoned upstream"; # Added 2020-11-30
   cpuminer-multi = throw "cpuminer-multi has been removed: deleted by upstream"; # Added 2022-01-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d963d210c19f..6186f4d67bea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23638,8 +23638,6 @@ with pkgs;
 
   comixcursors = callPackage ../data/icons/comixcursors {};
 
-  coreclr = callPackage ../development/compilers/coreclr { };
-
   corefonts = callPackage ../data/fonts/corefonts { };
 
   courier-prime = callPackage ../data/fonts/courier-prime { };
