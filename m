From: "Jakob Neufeld" <jakobneufeld@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] auslogger: init at 0.1.4
Date: Thu, 11 Aug 2022 10:49:49 +0000
Message-ID: <186083.patch.0c7603969bbc@nixpkgs.nixlore.dev>
In-Reply-To: <186083@nixpkgs.nixlore.dev>
References: <186083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186083/commits/0c7603969bbc15a4e3784b5ba7f855e69ff625cb
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/auslogger/default.nix | 76 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/applications/misc/auslogger/default.nix

diff --git a/pkgs/applications/misc/auslogger/default.nix b/pkgs/applications/misc/auslogger/default.nix
new file mode 100644
index 000000000000..38b6ea0b13d5
--- /dev/null
+++ b/pkgs/applications/misc/auslogger/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, rustPlatform
+, fetchFromSourcehut
+, fetchpatch
+, libGL
+, vulkan-loader
+, wayland
+, wayland-protocols
+, libxkbcommon
+, libX11
+, libXrandr
+, libXi
+, libXcursor
+, scdoc
+, installShellFiles
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "auslogger";
+  version = "0.1.4";
+
+  src = fetchFromSourcehut {
+    owner = "~mastersoft";
+    vc = "git";
+    repo = "Auslogger";
+    rev = "v${version}";
+    sha256 = "sha256-Tw3KL90RUkXtYBuV4JtbyAywRFFYH+K5korKoUEqCcQ=";
+  };
+
+  cargoSha256 = "sha256-7YZJ9EhUn4CvXQQILpUcjTQrOv/ZHwh2Wx1HYlD6rgo=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libxkbcommon
+    libX11
+    libXrandr
+    libXi
+    libXcursor
+  ];
+
+  preFixup = ''
+    runHook preInstall
+    installManPage man/auslogger.1
+    runHook postInstall
+  '';
+
+  postFixup =
+    let
+      libPath = lib.makeLibraryPath [
+        libGL
+        vulkan-loader
+        wayland
+        wayland-protocols
+        libxkbcommon
+        libX11
+        libXrandr
+        libXi
+        libXcursor
+      ];
+    in
+    ''
+      patchelf --set-rpath "${libPath}" "$out/bin/auslogger"
+    '';
+
+  meta = with lib; {
+    # Linux only
+    platforms = lib.platforms.unix;
+    description = "A simple program for locking, restarting and shutting down. Designed for tiling window managers.";
+    homepage = "https://sr.ht/~mastersoft/Auslogger";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ drzoidberg ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf205bd3bba4..f6674cd0d893 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1085,6 +1085,8 @@ with pkgs;
 
   aescrypt = callPackage ../tools/misc/aescrypt { };
 
+  auslogger = callPackage ../applications/misc/auslogger { };
+
   aether-lv2 = callPackage ../applications/audio/aether-lv2 { };
 
   acme-client = callPackage ../tools/networking/acme-client {
