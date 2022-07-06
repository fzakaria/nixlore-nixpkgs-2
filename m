From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xosview: init at 1.23
Date: Wed, 06 Jul 2022 04:29:24 +0000
Message-ID: <180306.patch.c2c8e8fdd2e3@nixpkgs.nixlore.dev>
In-Reply-To: <180306@nixpkgs.nixlore.dev>
References: <180306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180306/commits/c2c8e8fdd2e30937fc746c54a7b76c6ee87417b1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xosview/default.nix | 39 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/X11/xosview/default.nix

diff --git a/pkgs/tools/X11/xosview/default.nix b/pkgs/tools/X11/xosview/default.nix
new file mode 100644
index 000000000000..ca8eac38aa21
--- /dev/null
+++ b/pkgs/tools/X11/xosview/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libX11
+, libXpm
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xosview";
+  version = "1.23";
+
+  src = fetchFromGitHub {
+    owner = "hills";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-CoBVFTCpvZkIe/g+17JNV1y0G9K+t+p3EE9C5kuBe2k=";
+  };
+
+  dontConfigure = true;
+
+  buildInputs = [
+    libX11
+    libXpm
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "PLATFORM=linux"
+  ];
+
+  meta = with lib; {
+    homepage = "http://www.pogo.org.uk/~mark/xosview/";
+    description = "A classic system monitoring tool";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = with platforms; linux;
+  };
+})
+# TODO: generalize to other platforms
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49ca9628f7a2..203bb5cb351d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35452,6 +35452,8 @@ with pkgs;
 
   xosd = callPackage ../misc/xosd { };
 
+  xosview = callPackage ../tools/X11/xosview { };
+
   xosview2 = callPackage ../tools/X11/xosview2 { };
 
   xow_dongle-firmware = callPackage ../os-specific/linux/firmware/xow_dongle-firmware { };
