From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/36] squeekboard: init at 1.9.1
Date: Sun, 24 May 2020 10:51:38 +0000
Message-ID: <88767.patch.5c23eb6ab884@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/5c23eb6ab884cb0c0b34926065f999a938f0c1a2
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/squeekboard/default.nix | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/applications/misc/squeekboard/default.nix

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
new file mode 100644
index 000000000000..d22695029232
--- /dev/null
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -0,0 +1,84 @@
+{ stdenv
+, pkgs
+, fetchFromGitLab
+, cmake
+, meson
+, ninja
+, pkgconfig
+, gnome3
+, glib
+, gtk3
+, wayland
+, wayland-protocols
+, rustc
+, cargo
+, libcroco
+, libxml2
+, libxkbcommon
+, rustPlatform
+, makeWrapper
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "squeekboard";
+  version = "1.9.1";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = pname;
+    rev = "334898c5a5d45a5883654b4f2f07f28ac8f2bfc4";
+    sha256 = "1nrihpffr91p3ipif5k5z9vcvkwxk6qy8hp93w13s7gnwl2g93hx";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    rustc
+    cargo
+    glib.dev
+    gtk3.dev
+    wayland
+    gnome3.gnome-desktop
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glib.dev
+    gtk3.dev
+    gnome3.gnome-desktop
+    wayland
+    wayland-protocols
+    libcroco
+    libxml2
+    libxkbcommon
+  ];
+
+  cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
+
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  configurePhase = "meson . _build/";
+  buildPhase = ''
+    ninja -C _build test
+  '';
+  installPhase = ''
+    runHook preInstall && DESTDIR="$out" ninja -C _build install && runHook postInstall
+  '';
+
+  postFixup = ''
+    mkdir -p $out/bin
+    cp _build/src/squeekboard $out/bin/
+  '';
+
+  check = false;
+
+  meta = with stdenv.lib; {
+    description = "Squeekboard is a virtual keyboard supporting Wayland";
+    homepage = https://source.puri.sm/Librem5/squeekboard;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ masipcat ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c4729c9eae8..3dca018018ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6759,6 +6759,8 @@ in
 
   squashfuse = callPackage ../tools/filesystems/squashfuse { };
 
+  squeekboard = callPackage ../applications/misc/squeekboard { };
+
   srcml = callPackage ../applications/version-management/srcml { };
 
   srt-to-vtt-cl = callPackage ../tools/cd-dvd/srt-to-vtt-cl { };
