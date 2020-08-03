From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mamba: init at 1.1
Date: Mon, 03 Aug 2020 17:48:27 +0000
Message-ID: <94615.patch.8a220dfe9c34@nixpkgs.nixlore.dev>
In-Reply-To: <94615@nixpkgs.nixlore.dev>
References: <94615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94615/commits/8a220dfe9c34d4c302aee97afc21b59dcc8fe728
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mamba/default.nix | 45 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/audio/mamba/default.nix

diff --git a/pkgs/applications/audio/mamba/default.nix b/pkgs/applications/audio/mamba/default.nix
new file mode 100644
index 000000000000..75f728f44cce
--- /dev/null
+++ b/pkgs/applications/audio/mamba/default.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, fetchFromGitHub
+, xorg
+, cairo
+, libjack2
+, pcre
+, libXdmcp
+, libsigcxx
+, liblo
+, pkgconfig
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mamba";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "Mamba";
+    rev = "v${version}";
+    sha256 = "1rjy7l9sx8xvk64s29g0jrrirm5h2qg0pdvvz4i1kkbs7nasnjm5";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    xorg.libX11
+    xorg.libpthreadstubs
+    cairo
+    libjack2
+    pcre
+    libXdmcp
+    libsigcxx
+    liblo
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/brummer10/Mamba";
+    description = "Virtual MIDI keyboard for Jack Audio Connection Kit";
+    maintainers = [ maintainers.magnetophon ];
+    license = licenses.bsd0;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56342cad1210..c31b532fa20a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26373,6 +26373,8 @@ in
     icu = icu58;
   };
 
+  mamba = callPackage ../applications/audio/mamba{ };
+
   mame = libsForQt5.callPackage ../misc/emulators/mame {
     inherit (darwin.apple_sdk.frameworks) CoreAudioKit ForceFeedback;
   };
