From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tabnine: init at 3.1.1
Date: Thu, 01 Oct 2020 12:44:32 +0000
Message-ID: <99264.patch.1a64843a8494@nixpkgs.nixlore.dev>
In-Reply-To: <99264@nixpkgs.nixlore.dev>
References: <99264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99264/commits/1a64843a84948a1b224ed456bc889091e917beba
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tabnine/default.nix | 34 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/tabnine/default.nix

diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
new file mode 100644
index 000000000000..7ced6dbb00c5
--- /dev/null
+++ b/pkgs/development/tools/tabnine/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchurl }:
+
+let
+  target =
+    if stdenv.hostPlatform.system == "x86_64-darwin" then
+      "x86_64-apple-darwin"
+    else if stdenv.hostPlatform.system == "x86_64-linux" then
+      "x86_64-unknown-linux-musl"
+    else throw "Not supported on ${stdenv.hostPlatform.system}";
+in stdenv.mkDerivation rec {
+  pname = "tabnine";
+  version = "3.1.1";
+
+  src = fetchurl {
+    url = "https://update.tabnine.com/${version}/${target}/TabNine";
+    sha256 = "w+Ufy4pICfQmseKCeohEQIP0VD6YrkYTEn41HX40Zlw=";
+  };
+
+  dontBuild = true;
+  dontUnpack = true;
+
+  installPhase = ''
+    chmod +x $src
+    mkdir -p $out/bin
+    ln -s $src $out/bin/TabNine
+  '';
+
+  meta = {
+    homepage = "https://tabnine.com";
+    description = "Smart Compose for code that uses deep learning to help you write code faster";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-darwin" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3b4ebdcb940..51b344f622b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7279,6 +7279,8 @@ in
 
   t = callPackage ../tools/misc/t { };
 
+  tabnine = callPackage ../development/tools/tabnine { };
+
   t1utils = callPackage ../tools/misc/t1utils { };
 
   talkfilters = callPackage ../misc/talkfilters {};
