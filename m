From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gash-utils: init at 0.2.0
Date: Thu, 13 Jul 2023 11:27:54 +0000
Message-ID: <243255.patch.df9991c8c2c8@nixpkgs.nixlore.dev>
In-Reply-To: <243255@nixpkgs.nixlore.dev>
References: <243255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243255/commits/df9991c8c2c83a2346723bcc53d8dcd745437969
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gash-utils/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ga/gash-utils/package.nix

diff --git a/pkgs/by-name/ga/gash-utils/package.nix b/pkgs/by-name/ga/gash-utils/package.nix
new file mode 100644
index 000000000000..eeaf2b02a40b
--- /dev/null
+++ b/pkgs/by-name/ga/gash-utils/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchurl
+, guile
+, makeWrapper
+, pkg-config
+, gash
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gash-utils";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "mirror://savannah/gash/gash-utils-${finalAttrs.version}.tar.gz";
+    hash = "sha256-5qrlpvQP34xfhzD2bD+MMEe94A+M2XWV9arSRElZ1KM=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    guile # buildPlatform's guile is needed at build time
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    gash
+    guile
+  ];
+
+  postInstall = ''
+    for f in $out/bin/*; do
+      wrapProgram $f \
+        --prefix GUILE_LOAD_PATH : "${gash}/${guile.siteDir}"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Core POSIX utilities written in Guile Scheme";
+    homepage = "https://savannah.nongnu.org/projects/gash/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.all;
+  };
+})
