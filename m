From: "Taylor Snead" <taylorsnead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] farge: init at 1.0.8
Date: Sat, 25 Jul 2020 00:46:20 +0000
Message-ID: <93793.patch.3317b289b976@nixpkgs.nixlore.dev>
In-Reply-To: <93793@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793/commits/3317b289b97635a0083a45eebf93a8aef29e00f7
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/farge/default.nix | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/graphics/farge/default.nix

diff --git a/pkgs/applications/graphics/farge/default.nix b/pkgs/applications/graphics/farge/default.nix
new file mode 100644
index 000000000000..d61efd93bdef
--- /dev/null
+++ b/pkgs/applications/graphics/farge/default.nix
@@ -0,0 +1,34 @@
+{ lib, makeWrapper, fetchFromGitHub, bash, imagemagick, slurp, grim
+, wl-clipboard, feh, stdenv, waylandSupport ? true, imageSupport ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "farge";
+  version = "1.0.8";
+  src = fetchFromGitHub {
+    owner = "sdushantha";
+    repo = "farge";
+    rev = "f8fa80f7bebc174ab38efb02292b4d0dec03a7dc";
+    sha256 = "08z7dgc3wygl6s922s4gsi2fkrfmghzy82ivnivxr293b9mll7ar";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash imagemagick ]
+    ++ lib.optionals waylandSupport [ slurp grim wl-clipboard ]
+    ++ lib.optionals imageSupport [ feh ];
+
+  makeFlags = [ "DEST=$(out)/bin" ];
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+  postInstall = ''
+    wrapProgram "$out/bin/farge" --prefix PATH : "${lib.makeBinPath buildInputs}"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Click on a pixel on your screen and show its color value";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    homepage = "https://github.com/sdushantha/farge";
+    maintainers = [ maintainers.loafofpiecrust ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b5b1c294bf5..48d641715dba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20018,6 +20018,8 @@ in
 
   termshark = callPackage ../tools/networking/termshark { };
 
+  farge = callPackage ../applications/graphics/farge { };
+
   fbida = callPackage ../applications/graphics/fbida { };
 
   fdupes = callPackage ../tools/misc/fdupes { };
