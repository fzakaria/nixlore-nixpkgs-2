From: "SubhrajyotiSen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] detekt: init at 1.22.0
Date: Sat, 10 Dec 2022 08:06:41 +0000
Message-ID: <205421.patch.3018adb4f8b2@nixpkgs.nixlore.dev>
In-Reply-To: <205421@nixpkgs.nixlore.dev>
References: <205421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205421/commits/3018adb4f8b20bc6dc7d28395f5d2db69dacce0c
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/detekt/default.nix | 34 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/detekt/default.nix

diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
new file mode 100644
index 000000000000..2e57aa803de7
--- /dev/null
+++ b/pkgs/development/tools/detekt/default.nix
@@ -0,0 +1,34 @@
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
+  nativeBuildInputs = [ unzip makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir $out
+    unzip $src -d $out
+    mv $out/detekt-cli-$version/* $out
+    rm -rf $out/detekt-cli-$version
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/detekt-cli --prefix PATH : "${lib.makeBinPath [ jre_headless ]}"
+  '';
+
+  meta = with lib; {
+    description = "A static code analysis tool for Kotlin";
+    homepage = "https://detekt.dev/";
+    license = licenses.asl20;
+    platforms = jre_headless.meta.platforms;
+    maintainers = with maintainers; [ SubhrajyotiSen ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 726b157b81c9..32bbbcc26b83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -462,6 +462,8 @@ with pkgs;
 
   deadnix = callPackage ../development/tools/deadnix { };
 
+  detekt = callPackage ../development/tools/detekt {};
+
   dsq = callPackage ../tools/misc/dsq { };
 
   dufs = callPackage ../servers/http/dufs {
