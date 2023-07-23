From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meson64-tools: init at b09cefd1
Date: Sun, 23 Jul 2023 21:39:03 +0000
Message-ID: <245100.patch.81bb0a4536f6@nixpkgs.nixlore.dev>
In-Reply-To: <245100@nixpkgs.nixlore.dev>
References: <245100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245100/commits/81bb0a4536f6c6cf3f54885f0e7a567311f01b4c
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson64-tools/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/me/meson64-tools/package.nix

diff --git a/pkgs/by-name/me/meson64-tools/package.nix b/pkgs/by-name/me/meson64-tools/package.nix
new file mode 100644
index 000000000000..5572585b5ee4
--- /dev/null
+++ b/pkgs/by-name/me/meson64-tools/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "meson64-tools";
+  version = "unstable-2023-07-25";
+
+  src = fetchFromGitHub {
+    owner = "angerman";
+    repo = pname;
+    rev = "b09cefd1e001dbba14036857bf6e167bf1833f26";
+    hash = "sha256-/koIsslDNpaFHf1TV/0Xt0TiyhjL6tCz2oHQraYNhPA=";
+  };
+
+  nativeBuildInputs = with buildPackages; [
+    openssl
+    bison
+    flex
+    bc
+    python3
+  ];
+
+  preBuild = ''
+    patchShebangs --build .
+    patchShebangs --build ./mbedtls/scripts/generate_psa_constants.py
+    substituteInPlace mbedtls/programs/fuzz/Makefile --replace "python2" "python"
+    substituteInPlace mbedtls/tests/Makefile --replace "python2" "python"
+  '';
+
+  # Also prefix tool names since some names are really generic (e.g. `pkg`).
+  # Otherwise something could shadow those generic names in other builds.
+  postInstall = ''
+    (cd $out/bin
+      for bin in *; do
+        ln -s $bin meson64-g12-$bin
+      done
+    )
+  '';
+
+  makeFlags = [ "PREFIX=$(out)/bin" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/angerman/meson64-tools";
+    description = "Tools for Amlogic G12 platforms";
+    license = licenses.mit;
+    maintainers = with maintainers; [ oddlama ];
+  };
+}
