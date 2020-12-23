From: "FadenB" <fadenb@utzutzutz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wf-recorder-x: init at 20190712
Date: Wed, 23 Dec 2020 11:56:39 +0000
Message-ID: <107459.patch.bfb1576fb537@nixpkgs.nixlore.dev>
In-Reply-To: <107459@nixpkgs.nixlore.dev>
References: <107459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107459/commits/bfb1576fb53702d7297510314e517e8b1d58c26c
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/wf-recorder-x/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/video/wf-recorder-x/default.nix

diff --git a/pkgs/applications/video/wf-recorder-x/default.nix b/pkgs/applications/video/wf-recorder-x/default.nix
new file mode 100644
index 000000000000..b3d63ce4a573
--- /dev/null
+++ b/pkgs/applications/video/wf-recorder-x/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, meson, ninja, pkg-config, wayland, scdoc
+, wayland-protocols, ffmpeg, x264, libpulseaudio, ocl-icd, opencl-headers
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wf-recorder-x";
+  version = "20190712";
+
+  src = fetchFromGitHub {
+    owner = "schauveau";
+    repo = pname;
+    rev = "242fe219cc91ccc4aa54f886592b19be26c84856";
+    sha256 = "0ih2ix56fc3wqwilfcb88dvnny6kc9q4df7zbfd6brw7lcyjlamn";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config wayland scdoc ];
+  buildInputs = [
+    wayland-protocols ffmpeg x264 libpulseaudio ocl-icd opencl-headers
+  ];
+
+  meta = with stdenv.lib; {
+    description = "An experimental fork of wf-recorder with FFMpeg filters (libavfilter)";
+    inherit (src.meta) homepage;
+    license = licenses.mit;
+    maintainers = with maintainers; [ fadenb ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36dafc455852..1936209f33a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8180,6 +8180,8 @@ in
 
   wf-recorder = callPackage ../applications/video/wf-recorder { };
 
+  wf-recorder-x = callPackage ../applications/video/wf-recorder-x { };
+
   whipper = callPackage ../applications/audio/whipper { };
 
   whois = callPackage ../tools/networking/whois { };
