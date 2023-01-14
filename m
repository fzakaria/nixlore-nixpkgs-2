From: "SubhrajyotiSen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] detekt: init at 1.22.0
Date: Sat, 14 Jan 2023 20:24:51 +0000
Message-ID: <210755.patch.b9630aa93d8a@nixpkgs.nixlore.dev>
In-Reply-To: <210755@nixpkgs.nixlore.dev>
References: <210755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210755/commits/b9630aa93d8aac2a5ee225e8257662bc3dec6a00
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/detekt/default.nix | 40 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/tools/detekt/default.nix

diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
new file mode 100644
index 000000000000..393e425aa36d
--- /dev/null
+++ b/pkgs/development/tools/detekt/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, unzip, makeWrapper, jre_headless }:
+
+stdenv.mkDerivation rec {
+  pname = "detekt";
+  version = "1.22.0";
+
+  src = fetchurl {
+    url = "https://github.com/detekt/detekt/releases/download/v${version}/detekt-cli-${version}.zip";
+    sha256 = "0gj16k9hf20iwk91lf058b0yqd6bdqc702h5brjfp4wlp3ichfvw";
+  };
+
+  dontUnpack = true;
+  nativeBuildInputs = [ unzip makeWrapper ];
+
+  preBuild = ''
+    export JAVA_HOME=${jre_headless}
+  '';
+
+  installPhase = ''
+    mkdir $out
+    unzip $src -d $out
+    mv $out/detekt-cli-${version}/* $out
+    mv $out/bin/detekt-cli $out/bin/detekt
+    mv $out/bin/detekt-cli.bat $out/bin/detekt.bat
+    rm -rf $out/detekt-cli-${version}
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/detekt --prefix PATH : "${lib.makeBinPath [ jre_headless ]}"
+  '';
+
+  meta = with lib; {
+    description = "A static code analysis tool for Kotlin";
+    homepage = "https://detekt.dev/";
+    license = licenses.asl20;
+    platforms = jre_headless.meta.platforms;
+    changelog = "https://github.com/detekt/detekt/releases";
+    maintainers = with maintainers; [ SubhrajyotiSen ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b69a3da3c3e0..9eca4a4eae49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19095,6 +19095,8 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
+  detekt = callPackage ../development/tools/detekt { };
+
   dhex = callPackage ../applications/editors/dhex { };
 
   double-conversion = callPackage ../development/libraries/double-conversion { };
