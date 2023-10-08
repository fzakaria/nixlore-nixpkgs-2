From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] udev-gothic-font: init at 1.3.1
Date: Sun, 08 Oct 2023 01:36:03 +0000
Message-ID: <259668.patch.a3586932f0ef@nixpkgs.nixlore.dev>
In-Reply-To: <259668@nixpkgs.nixlore.dev>
References: <259668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259668/commits/a3586932f0ef78611fadd8fe01df12dbc97f2a15
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udev-gothic-font/package.nix | 27 ++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ud/udev-gothic-font/package.nix

diff --git a/pkgs/by-name/ud/udev-gothic-font/package.nix b/pkgs/by-name/ud/udev-gothic-font/package.nix
new file mode 100644
index 000000000000..437d414ea169
--- /dev/null
+++ b/pkgs/by-name/ud/udev-gothic-font/package.nix
@@ -0,0 +1,27 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "udev-gothic-font";
+  version = "1.3.1";
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/udev-gothic/releases/download/v${version}/UDEVGothic_v${version}.zip";
+    sha256 = "1ka4lmi46d3zqvdagxm1l7wm36b75w80ipjsngj2zffnfx3s8msv";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/udev-gothic
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A programming font that combines BIZ UD Gothic and JetBrains Mono";
+    homepage = "https://github.com/yuru7/udev-gothic";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ haruki7049 ];
+  };
+}
