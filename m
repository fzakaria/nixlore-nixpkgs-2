From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guacamole: init at 1.4.0
Date: Sun, 31 Jul 2022 15:39:55 +0000
Message-ID: <184255.patch.660f42ddfba1@nixpkgs.nixlore.dev>
In-Reply-To: <184255@nixpkgs.nixlore.dev>
References: <184255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184255/commits/660f42ddfba112697acfeb05b1aa2f223904e14e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/guacamole/default.nix | 95 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/servers/guacamole/default.nix

diff --git a/pkgs/servers/guacamole/default.nix b/pkgs/servers/guacamole/default.nix
new file mode 100644
index 000000000000..fbd943aaa563
--- /dev/null
+++ b/pkgs/servers/guacamole/default.nix
@@ -0,0 +1,95 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, autoreconfHook
+, cairo
+, libjpeg_turbo
+, libpng
+, libossp_uuid
+, freerdp
+, pango
+, libssh2
+, libvncserver
+, libpulseaudio
+, openssl
+, libvorbis
+, libwebp
+, pkg-config
+, perl
+, libtelnet
+, inetutils
+, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "guacamole";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "guacamole-server";
+    rev = version;
+    sha256 = "sha256-aosKpgMJxTxhXbuqIgpeR65pmr5GGraBOLCzmpYZ2qs=";
+  };
+
+  NIX_CFLAGS_COMPILE= [
+    "-Wno-error=format-truncation"
+    "-Wno-error=format-overflow"
+  ];
+
+  buildInputs = [
+    freerdp
+    autoreconfHook
+    pkg-config
+    cairo
+    libpng
+    libjpeg_turbo
+    libossp_uuid
+    pango
+    libssh2
+    libvncserver
+    libpulseaudio
+    openssl
+    libvorbis
+    libwebp
+    libtelnet
+    perl
+    makeWrapper
+  ];
+
+  propogatedBuildInputs = [
+    freerdp
+    autoreconfHook
+    pkg-config
+    cairo
+    libpng
+    libjpeg_turbo
+    libossp_uuid
+    freerdp
+    pango
+    libssh2
+    libvncserver
+    libpulseaudio
+    openssl
+    libvorbis
+    libwebp
+    inetutils
+  ];
+
+  patchPhase = ''
+    substituteInPlace ./src/protocols/rdp/keymaps/generate.pl --replace /usr/bin/perl "${perl}/bin/perl"
+    substituteInPlace ./src/protocols/rdp/Makefile.am --replace "-Werror -Wall" "-Wall"
+  '';
+
+  postInstall = ''
+    wrapProgram $out/sbin/guacd --prefix LD_LIBRARY_PATH ":" $out/lib
+    '';
+
+  meta = with lib; {
+    description = "Clientless remote desktop gateway";
+    homepage = "https://guacamole.incubator.apache.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tomberek ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c64d4891a93..8b4341632df2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22360,6 +22360,8 @@ with pkgs;
 
   graph-cli = callPackage ../tools/graphics/graph-cli { };
 
+  guacamole = callPackage ../servers/guacamole { };
+
   h2o = callPackage ../servers/http/h2o { };
 
   haka = callPackage ../tools/security/haka { };
