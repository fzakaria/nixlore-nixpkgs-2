From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apeloader-bin: init at 1.o
Date: Fri, 19 Aug 2022 20:59:04 +0000
Message-ID: <187509.patch.c003bc363dda@nixpkgs.nixlore.dev>
In-Reply-To: <187509@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509/commits/c003bc363dda79cea969e68c6bb721b30ae789ba
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/apeloader-bin/default.nix    | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/interpreters/apeloader-bin/default.nix

diff --git a/pkgs/development/interpreters/apeloader-bin/default.nix b/pkgs/development/interpreters/apeloader-bin/default.nix
new file mode 100644
index 000000000000..0a6e026ea7af
--- /dev/null
+++ b/pkgs/development/interpreters/apeloader-bin/default.nix
@@ -0,0 +1,37 @@
+{ stdenvNoCC, lib, fetchurl, cosmopolitan }:
+
+stdenvNoCC.mkDerivation {
+  pname = "apeloader-bin";
+  version = "1.o";
+
+  src =
+    if stdenvNoCC.isDarwin
+    then
+      fetchurl {
+        url = "https://justine.lol/ape.macho";
+        hash = "sha256-YmOv6dNDZAinKaFL8Si3Upfx+NRixXAzmDfBhzlfquA=";
+      }
+    else
+      fetchurl {
+        url = "https://justine.lol/ape.elf";
+        hash = "sha256-5cVAZGX/TclfHn5UsY00x4Q99g6UP7e3K2iu6bWWNHM=";
+      };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install $src -D $out/bin/ape
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://justine.lol/apeloader/";
+    description = "interpreter for Cosmopolitan C programs";
+    inherit (cosmopolitan.meta) license;
+    mainProgram = "ape";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = teams.cosmopolitan.members;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59a1b054c0c0..e71b361a251b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15005,6 +15005,8 @@ with pkgs;
 
   apeloader = callPackage ../development/interpreters/apeloader { };
 
+  apeloader-bin = callPackage ../development/interpreters/apeloader-bin { };
+
   angelscript = callPackage ../development/interpreters/angelscript {};
 
   angelscript_2_22 = callPackage ../development/interpreters/angelscript/2.22.nix {};
