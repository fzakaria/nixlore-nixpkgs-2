From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xarcan: init at 0.6.0+unstable=2021-06-14
Date: Sun, 16 May 2021 20:29:46 +0000
Message-ID: <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287/commits/2c792998df1bfd6d03b2c6b674baaeede6e9f600
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xarcan/default.nix | 93 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/servers/x11/xarcan/default.nix

diff --git a/pkgs/servers/x11/xarcan/default.nix b/pkgs/servers/x11/xarcan/default.nix
new file mode 100644
index 000000000000..747ffd7cc048
--- /dev/null
+++ b/pkgs/servers/x11/xarcan/default.nix
@@ -0,0 +1,93 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, pkg-config
+, xorgproto
+, xtrans
+, libxshmfence
+, pixman
+, xkbcomp
+, libxkbfile
+, libXfont2
+, dbus
+, systemd
+, fontutil
+, mesa
+, epoxy
+, libmd
+, nettle
+, libgcrypt
+, openssl
+, libXdmcp
+, libdrm
+, libselinux
+, audit
+, libGL
+, libtirpc
+, libXau
+, arcan
+, libxcb
+, ninja
+, libX11
+, xcbutil
+, xcbutilwm
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xarcan";
+  version = "0.6.0+unstable=2021-06-14";
+
+  src = fetchFromGitHub {
+    owner = "letoram";
+    repo = pname;
+    rev = "98d28a5f2c6860bb191fbc1c9e577c18e4c9a9b7";
+    sha256 = "sha256-UTIVDKnYD/q0K6G7NJUKh1tHcqnsuiJ/cQxWuPMJ2G4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+  ];
+
+  buildInputs = [
+    xorgproto
+    xtrans
+    libxshmfence
+    pixman
+    xkbcomp
+    libxkbfile
+    libXfont2
+    dbus
+    systemd
+    fontutil
+    mesa
+    epoxy
+    libmd
+    nettle
+    libgcrypt
+    openssl
+    libXdmcp
+    libdrm
+    libselinux
+    audit
+    libGL
+    libtirpc
+    libXau
+    arcan
+    libxcb
+    ninja
+    libX11
+    xcbutil
+    xcbutilwm
+  ];
+
+  meta = with lib; {
+    description = "Patched Xserver that bridges connections to Arcan";
+    homepage = "https://github.com/letoram/letoram";
+    changelog = "https://github.com/letoram/letoram/releases/tag/${version}";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ a12l ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fcb7cae0b19..a21ceee56477 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20270,6 +20270,8 @@ in
     inherit (darwin.apple_sdk.libs) Xplugin;
   };
 
+  xarcan = callPackage ../servers/x11/xarcan { };
+
   # Use `lib.callPackageWith __splicedPackages` rather than plain `callPackage`
   # so as not to have the newly bound xorg items already in scope,  which would
   # have created a cycle.
