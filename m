From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dosbox-staging: init @ 0.77.1
Date: Sat, 09 Oct 2021 00:09:44 +0000
Message-ID: <141044.patch.16c2826c1ad1@nixpkgs.nixlore.dev>
In-Reply-To: <141044@nixpkgs.nixlore.dev>
References: <141044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141044/commits/16c2826c1ad157520f6d110ed33970844021a695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/emulators/dosbox-staging/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/misc/emulators/dosbox-staging/default.nix

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
new file mode 100644
index 000000000000..f00ff4f104e8
--- /dev/null
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, lib, fetchFromGitHub, writeShellScript
+, gtest, meson, ninja, pkgconfig
+, alsaLib, fluidsynth, libGL, libGLU, libogg, libpng, munt, opusfile, SDL2, SDL2_net
+}:
+
+let
+  dosbox_run = writeShellScript "dosbox" ''
+    $(dirname "$0")/dosbox-staging "$@"
+  '';
+
+in stdenv.mkDerivation rec {
+  pname = "dosbox-staging";
+  version = "0.77.1";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "07jwmmm1bhfxavlhl854cj8l5iy5hqx5hpwkkjbcwqg7yh9jfs2x";
+  };
+
+  nativeBuildInputs = [ gtest meson ninja pkgconfig ];
+  buildInputs = [ alsaLib fluidsynth libGL libGLU libogg libpng munt opusfile SDL2 SDL2_net ];
+
+  enableParallelBuilding = true;
+  hardeningDisable = [ "format" ];
+
+  mesonFlags = [
+    "--buildtype=release"
+    "-Ddefault_library=static"
+    "-Db_asneeded=true"
+    "-Dtry_static_libs=png"
+    "-Dfluidsynth:enable-floats=true"
+    "-Dfluidsynth:try-static-deps=true"
+  ];
+
+  postFixup = ''
+    # Rename binary, add a wrapper, and copy manual to avoid conflict with vanilla dosbox.
+    # Doing it this way allows us to work with frontends and launchers that expect the
+    # binary to be named dosbox, but get out of the way of vanilla dosbox if the user
+    # desires to install that as well.
+    mv $out/bin/dosbox $out/bin/${pname}
+    cp -r ${dosbox_run} "$out/bin/dosbox"
+    cp $out/share/man/man1/dosbox.1.gz $out/share/man/man1/${pname}.1.gz
+  '';
+
+  meta = with lib; {
+    description = "A modernized DOS emulator";
+    homepage = "https://dosbox-staging.github.io/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ joshuafern ];
+    platforms = platforms.unix;
+    priority = 101;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20960558ccec..5a0f500e5c34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31617,6 +31617,8 @@ with pkgs;
 
   dosbox = callPackage ../misc/emulators/dosbox { };
 
+  dosbox-staging = callPackage ../misc/emulators/dosbox-staging { };
+
   emu2 = callPackage ../misc/emulators/emu2 { };
 
   apt = callPackage ../tools/package-management/apt { };
