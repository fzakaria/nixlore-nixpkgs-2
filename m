From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunter: init at 1.3.5
Date: Tue, 06 Oct 2020 20:33:45 +0000
Message-ID: <99898.patch.fa1b702455dc@nixpkgs.nixlore.dev>
In-Reply-To: <99898@nixpkgs.nixlore.dev>
References: <99898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99898/commits/fa1b702455dc638437fc72d82ad021da98ff7f15
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/83554
---
 pkgs/applications/misc/hunter/default.nix | 66 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/misc/hunter/default.nix

diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
new file mode 100644
index 000000000000..79418c99d0af
--- /dev/null
+++ b/pkgs/applications/misc/hunter/default.nix
@@ -0,0 +1,66 @@
+{ stdenv
+, callPackage
+, makeRustPlatform
+, fetchFromGitHub
+, IOKit ? null
+, makeWrapper
+, glib
+, gst_all_1
+, libsixel
+}:
+
+assert stdenv.isDarwin -> IOKit != null;
+
+let
+  date = "2020-05-22";
+  mozillaOverlay = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "nixpkgs-mozilla";
+    rev = "e912ed483e980dfb4666ae0ed17845c4220e5e7c";
+    sha256 = "08fvzb8w80bkkabc1iyhzd15f4sm7ra10jn32kfch5klgl0gj3j3";
+  };
+  mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" {};
+  rustNightly = (mozilla.rustChannelOf { inherit date; channel = "nightly"; }).rust;
+  rustPlatform = makeRustPlatform {
+    cargo = rustNightly;
+    rustc = rustNightly;
+  };
+in
+rustPlatform.buildRustPackage rec {
+  pname = "hunter";
+  version = "1.3.5";
+
+  src = fetchFromGitHub {
+    owner = "rabite0";
+    repo = "hunter";
+    rev = "v${version}";
+    sha256 = "0z28ymz0kr726zjsrksipy7jz7y1kmqlxigyqkh3pyh154b38cis";
+  };
+
+  RUSTC_BOOTSTRAP=1;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-plugins-bad
+    libsixel
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [ IOKit ];
+
+  postInstall = ''
+    wrapProgram $out/bin/hunter --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+  '';
+
+  cargoSha256 = "18ycj1f310s74gkjz2hh4dqzjb3bnxm683968l1cbxs7gq20jzx6";
+
+  meta = with stdenv.lib; {
+    description = "The fastest file manager in the galaxy!";
+    homepage = "https://github.com/rabite0/hunter";
+    license = licenses.wtfpl;
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f75ab62977e..44064bc5907e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21233,6 +21233,8 @@ in
 
   hugo = callPackage ../applications/misc/hugo { };
 
+  hunter = callPackage ../applications/misc/hunter { };
+
   hydrogen = qt5.callPackage ../applications/audio/hydrogen { };
   hydrogen_0 = callPackage ../applications/audio/hydrogen/0.nix { }; # Old stable, has GMKit.
 
