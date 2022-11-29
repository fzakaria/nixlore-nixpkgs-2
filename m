From: "Dominic Delabruere" <ddelabru@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butt: init at 0.1.36
Date: Tue, 29 Nov 2022 01:21:25 +0000
Message-ID: <203543.patch.fbd363f6394e@nixpkgs.nixlore.dev>
In-Reply-To: <203543@nixpkgs.nixlore.dev>
References: <203543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203543/commits/fbd363f6394e27ad2d7951561bdbd72aa78bec7f
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/butt/default.nix | 57 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/audio/butt/default.nix

diff --git a/pkgs/applications/audio/butt/default.nix b/pkgs/applications/audio/butt/default.nix
new file mode 100644
index 000000000000..5580976117b5
--- /dev/null
+++ b/pkgs/applications/audio/butt/default.nix
@@ -0,0 +1,57 @@
+{ curl
+, dbus
+, fdk_aac
+, fetchurl
+, flac
+, fltk
+, lame
+, lib
+, libopus
+, libsamplerate
+, libshout
+, pkg-config
+, portaudio
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "butt";
+  version = "0.1.36";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/butt/${pname}-${version}.tar.gz";
+    sha256 = "1jg7662v88k432cb5dsn0hmbrn517whqw4dv113zp24q1c2kksmm";
+  };
+
+  buildInputs = [
+    curl
+    dbus
+    fdk_aac
+    flac
+    fltk
+    lame
+    libopus
+    libsamplerate
+    libshout
+    portaudio
+  ];
+  nativeBuildInputs = [ pkg-config ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Source client for icecast";
+    longDescription = ''
+      butt (broadcast using this tool) is an easy to use, multi OS streaming
+      tool. It supports ShoutCast and IceCast and runs on Linux, MacOS and
+      Windows. The main purpose of butt is to stream live audio data from your
+      computer's mic or line input to a Shoutcast or Icecast server. Recording
+      is also possible. It is NOT intended to be a server by itself or
+      automatically stream a set of audio files.
+    '';
+    homepage = "https://danielnoethen.de/butt/";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.ddelabru ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a286d86b7c23..dcfd5b19f7e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2436,6 +2436,8 @@ with pkgs;
 
   bunyan-rs = callPackage ../development/tools/bunyan-rs { };
 
+  butt = callPackage ../applications/audio/butt { };
+
   callaudiod = callPackage ../applications/audio/callaudiod { };
 
   calls = callPackage ../applications/networking/calls { };
