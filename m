From: "mohe2015" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] phpmyadmin: init at 5.0.4
Date: Tue, 13 Oct 2020 20:38:30 +0000
Message-ID: <100445.patch.e8b21a8158c4@nixpkgs.nixlore.dev>
In-Reply-To: <100445@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445/commits/e8b21a8158c41a009363624d69726d682ff87327
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/phpmyadmin/default.nix | 38 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/servers/web-apps/phpmyadmin/default.nix

diff --git a/pkgs/servers/web-apps/phpmyadmin/default.nix b/pkgs/servers/web-apps/phpmyadmin/default.nix
new file mode 100644
index 000000000000..d6b6c40d6a78
--- /dev/null
+++ b/pkgs/servers/web-apps/phpmyadmin/default.nix
@@ -0,0 +1,38 @@
+{ pkgs, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "phpmyadmin";
+  version = "5.0.4";
+
+  src = fetchurl {
+    url = "https://files.phpmyadmin.net/phpMyAdmin/${version}/phpMyAdmin-${version}-all-languages.tar.gz";
+    sha256 = "+7mTt0p8Kc4vzba2viKwtsWL/43zKSq0L2KAhxRQwxY=";
+  };
+
+  phpConfig = pkgs.writeText "config.php" ''
+  <?php
+    return require(getenv('PHPMYADMIN_CONFIG'));
+  ?>
+  '';
+
+  phases = [
+    "unpackPhase"
+    "installPhase"
+  ];
+
+  installPhase =
+  ''
+    mkdir -p $out
+    cp -r * $out/
+
+    cp ${phpConfig} $out/config.inc.php
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A web interface for MySQL and MariaDB";
+    license = licenses.gpl2Only;
+    homepage = "https://www.phpmyadmin.net/";
+    maintainers = with maintainers; [mohe2015];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4226f35c7fa6..fa8becfc3c59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27562,6 +27562,8 @@ in
 
   pgfplots = callPackage ../tools/typesetting/tex/pgfplots { };
 
+  phpmyadmin = callPackage ../servers/web-apps/phpmyadmin { };
+
   physlock = callPackage ../misc/screensavers/physlock { };
 
   pjsip = callPackage ../applications/networking/pjsip {
