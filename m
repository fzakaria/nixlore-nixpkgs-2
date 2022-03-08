From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dottrace: init at 2021.3.3
Date: Tue, 08 Mar 2022 12:45:00 +0000
Message-ID: <163316.patch.d5838717b18f@nixpkgs.nixlore.dev>
In-Reply-To: <163316@nixpkgs.nixlore.dev>
References: <163316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163316/commits/d5838717b18f53a495f60e0e37ff99efa0252f48
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dottrace/default.nix | 47 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/tools/dottrace/default.nix

diff --git a/pkgs/development/tools/dottrace/default.nix b/pkgs/development/tools/dottrace/default.nix
new file mode 100644
index 000000000000..8c8649ba03f5
--- /dev/null
+++ b/pkgs/development/tools/dottrace/default.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchurl, dotnet-runtime }:
+
+with lib;
+stdenv.mkDerivation rec {
+  pname = "dottrace";
+  version = "2021.3.3";
+
+  src = fetchurl {
+    url = "https://download.jetbrains.com/resharper/dotUltimate.${version}/JetBrains.dotTrace.CommandLineTools.linux-x64.${version}.tar.gz";
+    sha256 = "sha256-PcJX0IO/P0i3Am3MEZuauX9FQeX9ojxzWCnxIDekPNo=";
+  };
+
+  unpackPhase = ''
+    mkdir dist
+    cd dist
+    tar -xzf ${src}
+  '';
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    mkdir -p $out/dist
+    mkdir -p $out/bin
+    cp -r ./ $out/dist
+    rm -rf $out/dist/dotnet #removing bundled dotnet
+    ln -s $out/dist/dottrace $out/bin/dottrace
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/dist/runtime-dotnet.sh --replace 'dotnet="$root/$platform-$architecture/dotnet"' 'dotnet=${dotnet-runtime}'
+    substituteInPlace $out/bin/dottrace --replace 'root=$(dirname "$0")' 'root=$(dirname "$0")/../dist'
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/dottrace | grep ${version}
+  '';
+
+  meta = {
+    description = ".NET Performance Profiler CLI";
+    homepage = "https://www.jetbrains.com/profiler/";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.gbtb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b53d617a5ed5..1f71aa0ad0bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -334,6 +334,8 @@ with pkgs;
 
   deadnix = callPackage ../development/tools/deadnix { };
 
+  dottrace = callPackage ../development/tools/dottrace { };
+
   each = callPackage ../tools/text/each { };
 
   eclipse-mat = callPackage ../development/tools/eclipse-mat { };
