From: "Pham Van Thong" <thongpv87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add ibus-bamboo engine for ibus input method
Date: Fri, 07 Aug 2020 17:25:25 +0000
Message-ID: <94882.patch.373171e7a027@nixpkgs.nixlore.dev>
In-Reply-To: <94882@nixpkgs.nixlore.dev>
References: <94882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94882/commits/373171e7a02712bf74dcb2bbdfb18fac5687964a
X-GitHub-Login: thongpv87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-bamboo/default.nix      | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
new file mode 100644
index 000000000000..4b2d6418a58a
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
@@ -0,0 +1,33 @@
+{ fetchFromGitHub, stdenv, go, xorg, gnused }:
+stdenv.mkDerivation
+{
+  pname = "ibus-bamboo";
+  version = "v0.6.5";
+
+  src = fetchFromGitHub {
+    owner = "BambooEngine";
+    repo = "ibus-bamboo";
+    rev = "3f4c148228c239c80d787cca207604f6acd95660";
+    sha256= "00fs9mlcvyrybm356q7yl5g2s03j6drsgc82qkx5hx73i56pyd0j";
+  };
+
+  nativeBuildInputs = [ gnused ];
+  buildInputs = [ go xorg.libX11 xorg.libXtst xorg.libXi ];
+
+  patchPhase = "sed -i 's|PREFIX=/usr|PREFIX=|' Makefile";
+  buildPhase = "GOCACHE=$NIX_BUILD_TOP/gocache make build";
+  installPhase = "DESTDIR=$out GOCACHE=$NIX_BUILD_TOP/gocache make install";
+  fixupPhase = ''
+    sed -i "s|/usr/lib/ibus-engine-bamboo|$out/lib/ibus-engine-bamboo|" $out/share/ibus/component/bamboo.xml
+    sed -i "s|/usr/share/ibus-bamboo|$out/share/ibus-bamboo|" $out/share/ibus/component/bamboo.xml
+    sed -i "s|>Bamboo<|>bamboo<|" $out/share/ibus/component/bamboo.xml
+  '';
+
+  meta = with stdenv.lib; {
+    isIbusEngine = true;
+    description = "IBus interface to the vietnamese input method";
+    homepage = "https://github.com/BambooEngine";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
