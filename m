From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] piler: init at 1.4.9
Date: Sat, 15 Oct 2022 12:22:59 +0000
Message-ID: <196130.patch.c714a909de5b@nixpkgs.nixlore.dev>
In-Reply-To: <196130@nixpkgs.nixlore.dev>
References: <196130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196130/commits/c714a909de5b125ceb07c22569b975780b26f72a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piler/package.nix | 92 +++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/pi/piler/package.nix

diff --git a/pkgs/by-name/pi/piler/package.nix b/pkgs/by-name/pi/piler/package.nix
new file mode 100644
index 000000000000..8f91da8afd04
--- /dev/null
+++ b/pkgs/by-name/pi/piler/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  tre,
+  libzip,
+  libmysqlclient,
+  which,
+  php,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "piler";
+  version = "1.4.9";
+
+  src = fetchFromGitHub {
+    owner = "jsuto";
+    repo = "piler";
+    rev = "refs/tags/piler-${finalAttrs.version}";
+    hash = "sha256-//ImnOZoa7M1kI5BsoUuXIz34IBYsQus4L9VWWZuCZg=";
+  };
+
+  postPatch = ''
+    # Patching Makefiles to avoid changing ownership of installed files
+    substituteInPlace Makefile.in \
+      --replace-fail "-o \$(RUNNING_USER) -g \$(RUNNING_GROUP) " ""
+    substituteInPlace src/Makefile.in \
+      --replace-fail "-o \$(RUNNING_USER) -g \$(RUNNING_GROUP) " ""
+    substituteInPlace src/Makefile.in \
+      --replace-fail "-m 6755" ""
+    substituteInPlace etc/Makefile.in \
+      --replace-fail "-g \$(RUNNING_GROUP) " ""
+    substituteInPlace util/Makefile.in \
+      --replace-fail "-o \$(RUNNING_USER) -g \$(RUNNING_GROUP) " ""
+
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = [ which ];
+
+  buildInputs = [
+    libmysqlclient
+    libzip
+    openssl
+    tre
+    php
+  ];
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "sbindir=/bin"
+    "bindir=/bin"
+    "sysconfdir=/etc"
+    "libdir=/lib"
+    "libexecdir=/libexec"
+    "datarootdir=/share"
+    "localstatedir=/var"
+  ];
+
+  configureFlags = [
+    "--with-database=mysql"
+    "--with-piler-user=root"
+  ];
+
+  postFixup = ''
+    substituteInPlace $out/var/piler/www/config.php \
+      --replace-fail "/etc/piler" "$out/etc/piler"
+    mv $out/etc/piler/config-site.dist.php $out/etc/piler/config-site.php
+
+    # FIXME
+    substituteInPlace $out/libexec/piler/postinstall.sh \
+      --replace "DATAROOTDIR=/share" "DATAROOTDIR=$out/share" \
+      --replace "SYSCONFDIR=/etc" "SYSCONFDIR=$out/etc" \
+      --replace "PILER_CONFIG_DIR=\"$\{SYSCONFDIR\}/piler\"" 'PILER_CONFIG_DIR="/var/lib/piler"'
+
+    substituteInPlace $out/etc/piler/manticore.conf.dist \
+      --replace-fail "'/var'" "'/var/lib'" \
+      --replace-fail "/var/piler" "/var/lib/piler"
+  '';
+
+  passthru.nixosTests.piler = nixosTests.piler;
+
+  meta = {
+    homepage = "https://www.mailpiler.org";
+    description = "Open source email archiving solution";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.onny ];
+  };
+})
