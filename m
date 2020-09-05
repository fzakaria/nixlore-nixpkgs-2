From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulsion: init at 5.0
Date: Sat, 05 Sep 2020 20:16:28 +0000
Message-ID: <97260.patch.39976c5fe180@nixpkgs.nixlore.dev>
In-Reply-To: <97260@nixpkgs.nixlore.dev>
References: <97260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97260/commits/39976c5fe180b98d04ad8ec1d4344fba409e6726
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/emulsion/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/graphics/emulsion/default.nix

diff --git a/pkgs/applications/graphics/emulsion/default.nix b/pkgs/applications/graphics/emulsion/default.nix
new file mode 100644
index 000000000000..7e0dd92042f6
--- /dev/null
+++ b/pkgs/applications/graphics/emulsion/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, rustPlatform, fetchFromGitHub, libX11, libXcursor, libXrandr, libXi, libGL, patchelf }:
+
+let
+  rpath = [ libX11 libXcursor libXrandr libXi libGL ];
+in
+
+rustPlatform.buildRustPackage rec {
+  pname = "emulsion";
+  version = "v5.0";
+
+  src = fetchFromGitHub {
+    owner = "ArturKovacs";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-AGSki0eMWCUgnG7AK2y6+3uJE1F9nqLGIO4rABr1nxI=";
+  };
+
+  cargoSha256 = "sha256-9f6imRK+UtblayDRFPra23xTh2hLRVE2WlBOkuvjZxk=";
+
+  buildInputs = rpath;
+  nativeBuildInputs = [ patchelf ];
+
+  postFixup = ''
+      patchelf --set-rpath "${stdenv.lib.makeLibraryPath rpath}" $out/bin/emulsion
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A fast and minimalistic image viewer";
+    homepage = "https://github.com/ArturKovacs/emulsion";
+    license = licenses.mit;
+    maintainers = with maintainers; [ TethysSvensson ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a5414477e9d..2e4c499e1135 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20157,6 +20157,8 @@ in
 
   inherit (gnome3) empathy;
 
+  emulsion = callPackage ../applications/graphics/emulsion { };
+
   enhanced-ctorrent = callPackage ../applications/networking/enhanced-ctorrent { };
 
   envelope = callPackage ../applications/office/envelope { };
