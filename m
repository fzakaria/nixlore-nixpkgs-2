From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] faun: init at 0.2.3
Date: Wed, 03 Aug 2022 21:49:55 +0000
Message-ID: <185063.patch.23b26704cef8@nixpkgs.nixlore.dev>
In-Reply-To: <185063@nixpkgs.nixlore.dev>
References: <185063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185063/commits/23b26704cef813e130e1000b2d57e1080828e31a
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faun/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/fa/faun/package.nix

diff --git a/pkgs/by-name/fa/faun/package.nix b/pkgs/by-name/fa/faun/package.nix
new file mode 100644
index 000000000000..0bde6a44c850
--- /dev/null
+++ b/pkgs/by-name/fa/faun/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromCodeberg,
+  flac,
+  libpulseaudio,
+  libvorbis,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "faun";
+  version = "0.2.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "WickedSmoke";
+    repo = "faun";
+    tag = "v${version}";
+    hash = "sha256-fUYKrs4nSIh/l3UQ+PA7F0RJ5hPBd99sjhex7LZ/Lik=";
+  };
+
+  buildInputs = [
+    flac
+    libpulseaudio
+    libvorbis
+  ];
+
+  # nonstandard configure script: uses '--prefix <dir>' (space) instead of '--prefix=<dir>'
+  dontAddPrefix = true;
+
+  postPatch = ''
+    patchShebangs configure
+  '';
+
+  configureFlags = [
+    "--prefix"
+    (placeholder "out")
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/WickedSmoke/faun";
+    description = "High-level C audio library";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ mausch ];
+    platforms = with lib.platforms; unix;
+  };
+}
