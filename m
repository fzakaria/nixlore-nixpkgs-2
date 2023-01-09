From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tickets-rs: init at 2023-01-09
Date: Mon, 09 Jan 2023 20:16:21 +0000
Message-ID: <209932.patch.e9d4dd35de09@nixpkgs.nixlore.dev>
In-Reply-To: <209932@nixpkgs.nixlore.dev>
References: <209932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209932/commits/e9d4dd35de09f870cf0b79299b10da5e16515202
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tickets-rs/default.nix | 68 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  3 ++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/servers/tickets-rs/default.nix

diff --git a/pkgs/servers/tickets-rs/default.nix b/pkgs/servers/tickets-rs/default.nix
new file mode 100644
index 000000000000..f00220ac0c7f
--- /dev/null
+++ b/pkgs/servers/tickets-rs/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  makeWrapper,
+  pkg-config,
+  fontconfig,
+  wayland,
+  libX11,
+  libXcursor,
+  libXrandr,
+  libXi,
+  libGL,
+  libxcb,
+  AppKit,
+}:
+
+let
+  libPath = lib.makeLibraryPath [
+    # broken on darwin: wayland
+    libX11
+    libXcursor
+    libXrandr
+    libXi
+    libxcb
+    libGL
+  ];
+in
+
+rustPlatform.buildRustPackage rec {
+  pname = "tickets-rs";
+  version = "unstable-2023-01-09";
+
+  src = fetchFromGitHub {
+    owner = "TheBiochemic";
+    repo = "tickets-rs";
+    rev = "be4e558c094103d266261b5a0226e8fcbebe473b";
+    sha256 = "sha256-cFV5CTVWGl7SQlHOdLECsOKixn4QFwmqizOhbmspR2I=";
+  };
+
+  cargoSha256 = "sha256-lS/va8mPC7iCzxxn2EjUetVS3wLS5i9ORjhq6q83nms=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = lib.optionals stdenv.isLinux [
+    fontconfig
+  ] ++ lib.optionals stdenv.isDarwin [
+    AppKit
+  ];
+
+  LD_LIBRARY_PATH = libPath;
+
+  postInstall = ''
+    wrapProgram "$out/bin/tickets-rs" --prefix LD_LIBRARY_PATH : "${libPath}"
+  '';
+
+  meta = with lib; {
+    description = "A Ticket Management Tool";
+    homepage = "https://github.com/TheBiochemic/tickets-rs";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ _0x4A6F ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9df56d2890b7..59d05e3c4996 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5435,6 +5435,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  tickets-rs = callPackage ../servers/tickets-rs {
+    inherit (darwin.apple_sdk.frameworks) AppKit;
+  };
   rsbep = callPackage ../tools/backup/rsbep { };
 
   rsyslog = callPackage ../tools/system/rsyslog {
