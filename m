From: "Soham Sen" <contact@sohamsen.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch: init at 1.5.6
Date: Tue, 07 Jun 2022 22:35:55 +0000
Message-ID: <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819/commits/21afeba49f87a3094c4af08712a3be0b7c3bb6aa
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fastfetch/default.nix | 81 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/tools/misc/fastfetch/default.nix

diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
new file mode 100644
index 000000000000..da7edfa9e420
--- /dev/null
+++ b/pkgs/tools/misc/fastfetch/default.nix
@@ -0,0 +1,81 @@
+{ chafa
+, cmake
+, dbus
+, dconf
+, fetchFromGitHub
+, glib
+, imagemagick_light
+, lib
+, libglvnd
+, libxcb
+, makeWrapper
+, ocl-icd
+, opencl-headers
+, pciutils
+, pkg-config
+, stdenv
+, vulkan-loader
+, wayland
+, xfce
+, xorg
+, zlib
+, enableChafa ? false
+, enableImageMagick ? false
+, enableOpenCLModule ? true
+, enableOpenGLModule ? true
+, enableVulkanModule ? true
+, enableWayland ? true
+, enableX11 ? true
+, enableXFCE ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fastfetch";
+  version = "1.5.6";
+
+  src = fetchFromGitHub {
+    owner = "LinusDierheimer";
+    repo = pname;
+    rev = version;
+    hash = "sha256-OsK78irfO9r6pSEmlN6mFoKhQZgBqIYO8syj5AHH4IE=";
+  };
+
+  nativeBuildInputs = [ cmake makeWrapper pkg-config ];
+
+  runtimeDependencies =
+    [
+      dbus
+      dconf
+      glib
+      pciutils
+      zlib
+    ]
+    ++ lib.optionals (enableChafa) [ chafa ]
+    ++ lib.optionals (enableImageMagick) [ imagemagick_light ]
+    ++ lib.optionals (enableOpenCLModule) [ ocl-icd ]
+    ++ lib.optionals (enableOpenGLModule) [ libglvnd ]
+    ++ lib.optionals (enableVulkanModule) [ vulkan-loader ]
+    ++ lib.optionals (enableWayland) [ wayland ]
+    ++ lib.optionals (enableX11) [ libxcb ]
+    ++ lib.optionals (enableXFCE) [ xfce.xfconf ];
+
+  buildInputs =
+    runtimeDependencies
+    ++ lib.optionals (enableOpenCLModule) [ opencl-headers ]
+    ++ lib.optionals (enableX11) [ xorg.libX11 ];
+
+  LD_LIBRARY_PATH = lib.makeLibraryPath runtimeDependencies;
+
+  postInstall = ''
+    wrapProgram $out/bin/fastfetch --prefix LD_LIBRARY_PATH : "${LD_LIBRARY_PATH}"
+    wrapProgram $out/bin/flashfetch --prefix LD_LIBRARY_PATH : "${LD_LIBRARY_PATH}"
+  '';
+
+  meta = with lib; {
+    description = "Like neofetch, but much faster";
+    homepage = "https://github.com/LinusDierheimer/fastfetch";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ yureien ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 432f56dd83c8..7d52e3823ab1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1163,6 +1163,8 @@ with pkgs;
 
   ejson2env = callPackage ../tools/admin/ejson2env { };
 
+  fastfetch = callPackage ../tools/misc/fastfetch { };
+
   davinci-resolve = callPackage ../applications/video/davinci-resolve { };
 
   gamemode = callPackage ../tools/games/gamemode {
