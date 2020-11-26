From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctrlr: init at 6.0.36
Date: Thu, 26 Nov 2020 16:03:54 +0000
Message-ID: <105047.patch.f91b36c911ce@nixpkgs.nixlore.dev>
In-Reply-To: <105047@nixpkgs.nixlore.dev>
References: <105047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105047/commits/f91b36c911ce70d96d4f5a4eaf4a6cb43cb80c36
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ctrlr/default.nix | 60 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/audio/ctrlr/default.nix

diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
new file mode 100644
index 000000000000..0590a519bae1
--- /dev/null
+++ b/pkgs/applications/audio/ctrlr/default.nix
@@ -0,0 +1,60 @@
+{ stdenv, fetchFromGitHub, pkg-config, alsaLib, curl, freetype, zenity
+, gtk3, webkitgtk, udev, boost, libbfd, makeDesktopItem, which, libX11
+, libXext, libXinerama }:
+
+let
+  desktopItem = makeDesktopItem rec {
+    name = "Ctrlr";
+    exec = name;
+    desktopName = name;
+    genericName = "Ctrlr MIDI panel";
+    categories = "Audio;AudioVideo;";
+  };
+in stdenv.mkDerivation rec {
+  pname = "ctrlr";
+  version = "6.0.36";
+
+  src = fetchFromGitHub {
+    owner = "RomanKubiak";
+    repo = "ctrlr";
+    # Scripts/git-revision.sh
+    rev = "2f9ce2ea74e49cb324442eae530b74aff59c35f2";
+    sha256 = "1hj15qms1dpi9v0qslsdqxq0kh659wh8ggzj9wym3mmw5nhxlwhq";
+    fetchSubmodules = true;
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ pkg-config boost ];
+  buildInputs = [
+    alsaLib curl freetype libX11 libXext libXinerama gtk3 webkitgtk
+    udev libbfd
+  ];
+
+  NIX_CFLAGS_COMPILE = [ "-DPACKAGE_VERSION" ];
+
+  postPatch = ''
+    substituteInPlace JUCE/modules/juce_gui_basics/native/juce_linux_FileChooser.cpp \
+      --replace '"which' '"${which}/bin/which' \
+      --replace '"zenity' '"${zenity}/bin/zenity'
+  '';
+
+  preBuild = ''
+    cd Builds/LinuxMakefile
+  '';
+
+  installPhase = ''
+    install -D -m755 build/Ctrlr $out/bin/Ctrlr
+    install -D -m755 build/Ctrlr.so $out/lib/vst/Ctrlr.so
+    install -D ${desktopItem}/share/applications/Ctrlr.desktop \
+      $out/share/applications/Ctrlr.desktop
+  '';
+
+  meta = with stdenv.lib; {
+    description = "MIDI editor for all your hardware";
+    homepage = "https://ctrlr.org/";
+    license = with licenses; [ gpl2 bsd3 ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ gnidorah ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43ced1f6b2e5..7eb4293bd2ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1086,6 +1086,10 @@ in
 
   cpuid = callPackage ../os-specific/linux/cpuid { };
 
+  ctrlr = callPackage ../applications/audio/ctrlr {
+    inherit (gnome3) zenity;
+  };
+
   ctrtool = callPackage ../tools/archivers/ctrtool { };
 
   crowbar = callPackage ../tools/security/crowbar { };
