From: "renesat" <smol.ivan97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpd: init at 1.2.2
Date: Mon, 02 May 2022 19:38:08 +0000
Message-ID: <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
In-Reply-To: <171304@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304/commits/62188e8b0fb7e0e2bc430f3cd7d2735b9ae0577c
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/warpd/default.nix           | 48 +++++++++++++++++++
 .../accessibility/warpd/usage_printf.patch    | 13 +++++
 pkgs/top-level/all-packages.nix               |  3 ++
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/accessibility/warpd/default.nix
 create mode 100644 pkgs/applications/accessibility/warpd/usage_printf.patch

diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
new file mode 100644
index 000000000000..62ea5778507e
--- /dev/null
+++ b/pkgs/applications/accessibility/warpd/default.nix
@@ -0,0 +1,48 @@
+{ waylandBuild ? false, lib, fetchFromGitHub, stdenv, xorg, installShellFiles
+, cairo, libxkbcommon, wayland, darwin }:
+
+stdenv.mkDerivation rec {
+  name = "warpd";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "rvaiya";
+    repo = "warpd";
+    rev = "v${version}";
+    sha256 = "sha256-0Pm6sqJ1ekZoUshKu9JnDFj5dBVRRdAoO8gyJnRMcS4=";
+  };
+
+  buildInputs = if waylandBuild then [
+    wayland
+    cairo
+    libxkbcommon
+  ] else if stdenv.isDarwin then
+    (with darwin.apple_sdk.frameworks; [ ApplicationServices Cocoa ])
+  else
+    (with xorg; [ libXi libXinerama libXft libXfixes libXtst libX11 libXext ]);
+
+  PLATFORM = if (waylandBuild && stdenv.isDarwin) then
+    throw "Wayland not support on Darwin!"
+  else if waylandBuild then
+    "wayland"
+  else
+    lib.optionalString stdenv.isDarwin "macos";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # TODO: Remove in version higher then 1.2.2
+  patches = [ ./usage_printf.patch ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    installManPage warpd.1.gz
+    install -m755 bin/warpd $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "A modal keyboard-driven virtual pointer";
+    homepage = "https://github.com/rvaiya/warpd";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ renesat ];
+  };
+}
diff --git a/pkgs/applications/accessibility/warpd/usage_printf.patch b/pkgs/applications/accessibility/warpd/usage_printf.patch
new file mode 100644
index 000000000000..894cc987fa77
--- /dev/null
+++ b/pkgs/applications/accessibility/warpd/usage_printf.patch
@@ -0,0 +1,13 @@
+diff --git a/src/warpd.c b/src/warpd.c
+index d7a3e81..95e2c2c 100644
+--- a/src/warpd.c
++++ b/src/warpd.c
+@@ -213,7 +213,7 @@ static void print_usage()
+ 		"  --grid                      Start warpd in hint grid and exit after the end of the session.\n"
+ 		;
+ 
+-	printf(usage);
++	printf("%s", usage);
+ }
+ 
+ static void print_version()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80bc32f334bd..3d5c56bd5e15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33959,6 +33959,9 @@ with pkgs;
 
   keynav = callPackage ../tools/X11/keynav { };
 
+  warpd = callPackage ../applications/accessibility/warpd { };
+  warpd-wayland = callPackage ../applications/accessibility/warpd { waylandBuild = true; };
+
   gnome-console = callPackage ../applications/terminal-emulators/gnome-console { };
 
   kmon = callPackage ../tools/system/kmon { };
