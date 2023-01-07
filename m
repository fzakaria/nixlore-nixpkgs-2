From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ourpaint: init at 0.1
Date: Sat, 07 Jan 2023 10:25:48 +0000
Message-ID: <209448.patch.9f57ee058e7f@nixpkgs.nixlore.dev>
In-Reply-To: <209448@nixpkgs.nixlore.dev>
References: <209448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209448/commits/9f57ee058e7f29d351be1aad97a96b1144fdb641
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ourpaint/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ou/ourpaint/package.nix

diff --git a/pkgs/by-name/ou/ourpaint/package.nix b/pkgs/by-name/ou/ourpaint/package.nix
new file mode 100644
index 000000000000..00bb6ef31d29
--- /dev/null
+++ b/pkgs/by-name/ou/ourpaint/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchzip
+, cmake
+, lagui
+, lcms2
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ourpaint";
+  version = "0.1";
+
+  src = fetchzip {
+    url = "https://www.wellobserve.com/Files/OurPaint/Releases/OurPaint_src_v${finalAttrs.version}.tar.gz";
+    hash = lib.fakeHash;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    lagui
+    lcms2
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 OurPaint $out/bin/OurPaint
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.wellobserve.com/?post=20221222155743";
+    description = "A featureless but programmable painting program";
+    license = lib.licenses.gpl3Plus;
+    # https://github.com/NixOS/nixpkgs/pull/209448#issuecomment-1374716174
+    platforms = with lib; intersectLists (intersectLists platforms.littleEndian platforms."64bit") platforms.linux;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+})
