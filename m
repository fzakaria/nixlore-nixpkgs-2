From: "MetaDark" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkBasalt: init at 0.3.2.2
Date: Mon, 06 Jul 2020 03:52:43 +0000
Message-ID: <92401.patch.a53a9b9d9439@nixpkgs.nixlore.dev>
In-Reply-To: <92401@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401/commits/a53a9b9d9439f19e5b1c2fa67bb94da08104d08c
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vkBasalt/default.nix | 47 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/graphics/vkBasalt/default.nix

diff --git a/pkgs/tools/graphics/vkBasalt/default.nix b/pkgs/tools/graphics/vkBasalt/default.nix
new file mode 100644
index 000000000000..febb39c98ecd
--- /dev/null
+++ b/pkgs/tools/graphics/vkBasalt/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, lib, fetchFromGitHub
+, glslang, meson, ninja, pkg-config
+, libX11
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vkBasalt${lib.optionalString stdenv.is32bit "32"}";
+  version = "0.3.2.2";
+
+  src = fetchFromGitHub {
+    owner = "DadSchoorse";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0xh6y831lf2rfwbpq82nh8ra9a745xrqrp7qd7hczw2pgwaqh44v";
+  };
+
+  # Patch layer library_path to use absolute path to libvkbasalt.so
+  # and rename layer in 32bit package so it can be installed alongside
+  # the 64bit package
+  postPatch = ''
+    substituteInPlace config/vkBasalt.json \
+      --replace libvkbasalt.so "$out/lib${lib.optionalString stdenv.is32bit "32"}/libvkbasalt.so"
+  '' + lib.optionalString stdenv.is32bit ''
+    substituteInPlace config/vkBasalt.json \
+      --replace VK_LAYER_VKBASALT_post_processing \
+                VK_LAYER_VKBASALT_post_processing_32
+  '';
+
+  nativeBuildInputs = [ glslang meson ninja pkg-config ];
+  buildInputs = [ libX11 ];
+
+  # Rename files in 32bit package so it can be installed alongside
+  # the 64bit package
+  postInstall = lib.optionalString stdenv.is32bit ''
+    mv "$out/lib" "$out/lib32"
+    mv "$out/share/vulkan/implicit_layer.d/vkBasalt.json" \
+      "$out/share/vulkan/implicit_layer.d/vkBasalt32.json"
+  '';
+
+  meta = with lib; {
+    description = "A Vulkan post processing layer for Linux";
+    homepage = "https://github.com/DadSchoorse/vkBasalt";
+    license = licenses.zlib;
+    maintainers = with maintainers; [ metadark ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97114ad14f18..f96bf6473a4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7441,6 +7441,8 @@ in
 
   viu = callPackage ../tools/graphics/viu { };
 
+  vkBasalt = callPackage ../tools/graphics/vkBasalt { };
+
   vnc2flv = callPackage ../tools/video/vnc2flv {};
 
   vncrec = callPackage ../tools/video/vncrec { };
