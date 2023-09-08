From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imposm: init at 0.11.1-unstable-2022-08-23
Date: Fri, 08 Sep 2023 12:28:21 +0000
Message-ID: <254023.patch.3e1836442c6e@nixpkgs.nixlore.dev>
In-Reply-To: <254023@nixpkgs.nixlore.dev>
References: <254023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254023/commits/3e1836442c6ea2d93d7bf800154462b2e77580e6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/imposm/default.nix | 52 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/misc/imposm/default.nix

diff --git a/pkgs/tools/misc/imposm/default.nix b/pkgs/tools/misc/imposm/default.nix
new file mode 100644
index 000000000000..1f5722250bc2
--- /dev/null
+++ b/pkgs/tools/misc/imposm/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, leveldb
+, geos
+}:
+
+buildGoModule rec {
+  pname = "imposm";
+  version = "0.11.1-unstable-2022-08-23";
+
+  src = fetchFromGitHub {
+    owner = "omniscale";
+    repo = "imposm3";
+    rev = "33e15acf7b3e0df1c4af25c5eda312842ef0cbb4";
+    hash = "sha256-ZtXmKS2ili3/StaHDq+s2ReKm7KtzPBH+ssbJHG3NF4=";
+  };
+
+  # Dependencies are vendored.
+  vendorHash = null;
+
+  buildInputs = [
+    leveldb
+    geos
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    make GO_LDFLAGS="-s -w" BUILD_REV=${src.rev} BUILD_BRANCH=master TAG=${version} imposm
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 imposm -t $out/bin
+
+    runHook postInstall
+  '';
+
+  # Tests require osmosis.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Importer for OpenStreetMap data";
+    homepage = "http://imposm.org/docs/imposm3/latest/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d3b19bc78c9..33c301ac4e0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22245,6 +22245,8 @@ with pkgs;
 
   imlibsetroot = callPackage ../applications/graphics/imlibsetroot { libXinerama = xorg.libXinerama; } ;
 
+  imposm = callPackage ../tools/misc/imposm { };
+
   impy = callPackage ../development/libraries/impy { };
 
   ineffassign = callPackage ../development/tools/ineffassign { };
