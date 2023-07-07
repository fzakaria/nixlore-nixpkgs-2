From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfred-launcher: init at 5.1.4_2195
Date: Fri, 07 Jul 2023 14:48:27 +0000
Message-ID: <242079.patch.baba2931e6b9@nixpkgs.nixlore.dev>
In-Reply-To: <242079@nixpkgs.nixlore.dev>
References: <242079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242079/commits/baba2931e6b94e42d5156d3583b72724e7683cd9
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alfred-launcher/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/al/alfred-launcher/package.nix

diff --git a/pkgs/by-name/al/alfred-launcher/package.nix b/pkgs/by-name/al/alfred-launcher/package.nix
new file mode 100644
index 000000000000..269fd25d25df
--- /dev/null
+++ b/pkgs/by-name/al/alfred-launcher/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, undmg
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "alfred-launcher";
+  version = "5.1.4_2195";
+
+  src = fetchurl {
+    url = "https://cachefly.alfredapp.com/Alfred_${finalAttrs.version}.dmg";
+    sha256 = "sha256-bV9OMHf+XNoPlhIMrRxQGvWZ14l/+6Jc8IUKmORKX/I=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+  dontPatchShebangs = true;
+
+  meta = with lib; {
+    description = "Application launcher and productivity software";
+    homepage = "https://www.alfredapp.com";
+    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = platforms.darwin;
+  };
+})
