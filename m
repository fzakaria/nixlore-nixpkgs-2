From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] udev-gothic-nf-font: init at 1.3.1
Date: Sun, 08 Oct 2023 01:36:04 +0000
Message-ID: <259668.patch.47f90dab251d@nixpkgs.nixlore.dev>
In-Reply-To: <259668@nixpkgs.nixlore.dev>
References: <259668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259668/commits/47f90dab251d12332adb6763db374d94d2c8564e
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ud/udev-gothic-nf-font/package.nix        | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ud/udev-gothic-nf-font/package.nix

diff --git a/pkgs/by-name/ud/udev-gothic-nf-font/package.nix b/pkgs/by-name/ud/udev-gothic-nf-font/package.nix
new file mode 100644
index 000000000000..71bf6dbfdfee
--- /dev/null
+++ b/pkgs/by-name/ud/udev-gothic-nf-font/package.nix
@@ -0,0 +1,27 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "udev-gothic-nf-font";
+  version = "1.3.1";
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/udev-gothic/releases/download/v${version}/UDEVGothic_NF_v${version}.zip";
+    sha256 = "1ilsdbybjflci897lrdr8khb212rgr9qnvaanhz6h2grjnypczz3";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/udev-gothic-nf
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A programming font that combines BIZ UD Gothic, JetBrains Mono and nerd-fonts";
+    homepage = "https://github.com/yuru7/udev-gothic";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ haruki7049 ];
+  };
+}
