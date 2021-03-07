From: "Leonard Pollak" <leonardp@tr-host.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] phppgadmin: init at 7.13.0
Date: Sun, 07 Mar 2021 12:35:55 +0000
Message-ID: <115328.patch.adc939237f49@nixpkgs.nixlore.dev>
In-Reply-To: <115328@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328/commits/adc939237f4952416c5e7d62b7f6c78509707b65
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/phppgadmin/default.nix | 29 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/web-apps/phppgadmin/default.nix

diff --git a/pkgs/servers/web-apps/phppgadmin/default.nix b/pkgs/servers/web-apps/phppgadmin/default.nix
new file mode 100644
index 000000000000..6a9a6be02236
--- /dev/null
+++ b/pkgs/servers/web-apps/phppgadmin/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, fetchFromGitHub } :
+
+stdenv.mkDerivation rec {
+  pname = "phppgadmin";
+  version = "7.13.0";
+
+  src = fetchFromGitHub {
+    owner  = "phppgadmin";
+    repo   = "phppgadmin";
+    rev    = "REL_${builtins.replaceStrings [ "." ] [ "-" ] version}";
+    sha256 = "13bnnidzp0q7c6jz7vcfamfi884h8q654n3x3f2b2clfpng0cc0v";
+  };
+
+  installPhase = ''
+    mkdir -p $out/
+    cp -R . $out/
+  '';
+
+  meta = with lib; {
+    description = "Administration utility for PostgreSQL";
+    longDescription = ''
+      phpPgAdmin is a fully functional web-based administration utility for a PostgreSQL database server.
+      It handles all the basic functionality as well as some advanced features such as triggers, views, and functions (stored procs).
+    '';
+    homepage = https://github.com/phppgadmin/phppgadmin;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.leonardp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d82563e25f1..3c3600eb4adb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32320,6 +32320,8 @@ with pkgs;
     openssl = openssl_1_0_2;
   };
 
+  phppgadmin = callPackage ../servers/web-apps/phppgadmin { };
+
   pgmodeler = libsForQt5.callPackage ../applications/misc/pgmodeler { };
 
   pgf = pgf2;
