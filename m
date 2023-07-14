From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jack-example-tools: init at 4
Date: Fri, 14 Jul 2023 02:41:11 +0000
Message-ID: <243378.patch.fc2fbefca53a@nixpkgs.nixlore.dev>
In-Reply-To: <243378@nixpkgs.nixlore.dev>
References: <243378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243378/commits/fc2fbefca53ae9cc4bbef468d62f1032a8281e53
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/example-tools.nix | 44 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  5 +++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/misc/jackaudio/example-tools.nix

diff --git a/pkgs/misc/jackaudio/example-tools.nix b/pkgs/misc/jackaudio/example-tools.nix
new file mode 100644
index 000000000000..6a684b2aff69
--- /dev/null
+++ b/pkgs/misc/jackaudio/example-tools.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja, bash
+, jack, libsamplerate, libsndfile
+
+# Optional Dependencies
+, readline ? null
+, libopus ? null
+, alsa-lib ? null
+, zita-alsa-pcmi ? null
+, zita-resampler ? null
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jack-example-tools";
+  version = "4";
+
+  src = fetchFromGitHub {
+    owner = "jackaudio";
+    repo = "jack-example-tools";
+    rev = finalAttrs.version;
+    sha256 = "sha256-5jmynNxwNVLxEZ1MaqQUG6kRwipDkjhrdDCbZHtmAHk=";
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+  buildInputs = let
+    shouldUsePkg = pkg: pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg;
+  in [
+    jack libsamplerate libsndfile libopus readline
+  ] ++ lib.filter shouldUsePkg [
+    alsa-lib zita-alsa-pcmi zita-resampler
+  ];
+
+  prePatch = ''
+    substituteInPlace scripts/meson_create_symlink \
+        --replace "/usr/bin/env sh" ${bash}/bin/bash
+  '';
+
+  meta = with lib; {
+    description = "JACK audio connection kit example clients and tools";
+    homepage = "https://jackaudio.org";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ goibhniu rvl ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52e51a58c119..ce85f9ac57ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39912,6 +39912,11 @@ with pkgs;
 
   libjack2 = jack2.override { prefix = "lib"; };
 
+  jack-example-tools = callPackage ../misc/jackaudio/example-tools.nix {
+    jack = jack2;  # includes libjackserver
+    libopus = libopus.override { withCustomModes = true; };
+  };
+
   jack-autoconnect = libsForQt5.callPackage ../applications/audio/jack-autoconnect { };
   jack_autoconnect = jack-autoconnect;
 
