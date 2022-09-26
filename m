From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayprompt: init at 2022-09-27
Date: Mon, 26 Sep 2022 17:47:00 +0000
Message-ID: <193071.patch.738e9211aef0@nixpkgs.nixlore.dev>
In-Reply-To: <193071@nixpkgs.nixlore.dev>
References: <193071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193071/commits/738e9211aef00162b1cf2224db0999e2162f5a75
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/wayprompt/default.nix | 52 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/security/wayprompt/default.nix

diff --git a/pkgs/tools/security/wayprompt/default.nix b/pkgs/tools/security/wayprompt/default.nix
new file mode 100644
index 000000000000..f4d6f1962f04
--- /dev/null
+++ b/pkgs/tools/security/wayprompt/default.nix
@@ -0,0 +1,52 @@
+{ pkgs
+, lib
+, stdenv
+, fetchFromSourcehut
+, zig
+, wayland
+, pkg-config
+, wayland-protocols
+, fcft
+, libxkbcommon
+, pixman
+}:
+
+stdenv.mkDerivation {
+  pname = "wayprompt-unstable";
+  version = "2022-09-27";
+  src = fetchFromSourcehut {
+    owner = "~leon_plickat";
+    repo = "wayprompt";
+    rev = "8a6fe7d1d3e8fb6cb54733a0cb10be521c0a72b4";
+    sha256 = "sha256-CylSDPp4gWVmqEe7xuPWINf8cLs1iqi8FYXyY6yGYlo=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ zig wayland pkg-config ];
+
+  buildInputs = [ wayland-protocols fcft libxkbcommon pixman ];
+
+  dontConfigure = true;
+
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    zig build --prefix $out
+    ln -sf wayprompt $out/bin/pinentry-wayprompt
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~leon_plickat/wayprompt";
+    description = "Multi-purpose prompt tool for Wayland";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    longDescription = ''
+      wayprompt provides a multi-purpose prompt tool for Wayland.
+    '';
+    maintainers = with maintainers; [ abbe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 979735e37135..757b937f9bfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22313,6 +22313,8 @@ with pkgs;
 
   wavpack = callPackage ../development/libraries/wavpack { };
 
+  wayprompt = callPackage ../tools/security/wayprompt { };
+
   wayland = callPackage ../development/libraries/wayland { };
   wayland-scanner = wayland.bin;
 
