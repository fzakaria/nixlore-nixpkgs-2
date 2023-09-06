From: "Knarkzel" <85593302+knarkzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] headphones-toolbox: init at 0.0.3
Date: Wed, 06 Sep 2023 18:39:38 +0000
Message-ID: <253680.patch.680f6ebb63bf@nixpkgs.nixlore.dev>
In-Reply-To: <253680@nixpkgs.nixlore.dev>
References: <253680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253680/commits/680f6ebb63bfd268a7970b1f9eb012380b33b0a1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/headphones-toolbox/default.nix      | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/applications/audio/headphones-toolbox/default.nix

diff --git a/pkgs/applications/audio/headphones-toolbox/default.nix b/pkgs/applications/audio/headphones-toolbox/default.nix
new file mode 100644
index 000000000000..4e076d55db7e
--- /dev/null
+++ b/pkgs/applications/audio/headphones-toolbox/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, dpkg
+, fetchurl
+, autoPatchelfHook
+, webkitgtk
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "headphones-toolbox";
+  version = "0.0.3";
+
+  src = fetchurl {
+    url = "https://github.com/george-norton/headphones-toolbox/releases/download/headphones-toolbox-beta-v4r2/ploopy-headphones-toolbox_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-r+ybcD6koSIJ/6cck3RNXmf758sRnhS1Y4kaYCNbveA=";
+  };
+
+  unpackCmd = ''
+    dpkg-deb -x $curSrc source
+  '';
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    webkitgtk
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv usr/bin $out
+    mv usr/lib $out
+    mv usr/share $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A UI for configuring Ploopy Headphones";
+    homepage = "https://github.com/george-norton/headphones-toolbox";
+    maintainers = with maintainers; [ knarkzel nyanbinary ];
+    license = licenses.gpl3Only;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "headphones-toolbox";
+  };
+})
