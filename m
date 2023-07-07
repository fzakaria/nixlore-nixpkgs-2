From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: init at 0.2023.11.07.08.02.stable_00
Date: Fri, 07 Jul 2023 11:17:54 +0000
Message-ID: <242041.patch.d8dd4d92b4a1@nixpkgs.nixlore.dev>
In-Reply-To: <242041@nixpkgs.nixlore.dev>
References: <242041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242041/commits/d8dd4d92b4a103c08878846a629568fec0f7c59d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/wa/warp-terminal/package.nix

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
new file mode 100644
index 000000000000..4b78fa9b9ce3
--- /dev/null
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, undmg
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "warp-terminal";
+  version = "0.2023.11.07.08.02.stable_00";
+
+  src = fetchurl {
+    url = "https://releases.warp.dev/stable/v${finalAttrs.version}/Warp.dmg";
+    hash = "sha256-oGsoIzNlrknaZtrGWT3oUEzwJIutxB1wnAvxTzF6Fis=";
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
+
+  meta = with lib; {
+    description = "Rust-based terminal";
+    homepage = "https://www.warp.dev";
+    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = platforms.darwin;
+  };
+})
