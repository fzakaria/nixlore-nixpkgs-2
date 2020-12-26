From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathics: init at 1.1.1
Date: Sat, 26 Dec 2020 17:51:51 +0000
Message-ID: <107652.patch.cb086e1e17c9@nixpkgs.nixlore.dev>
In-Reply-To: <107652@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652/commits/cb086e1e17c9a377fd087afc3a5abf0ac1a70f76
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathics/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/science/math/mathics/default.nix

diff --git a/pkgs/applications/science/math/mathics/default.nix b/pkgs/applications/science/math/mathics/default.nix
new file mode 100644
index 000000000000..dd95cce94340
--- /dev/null
+++ b/pkgs/applications/science/math/mathics/default.nix
@@ -0,0 +1,53 @@
+{ lib, fetchFromGitHub, buildPythonApplication, isPy3k
+, sympy, numpy, pint, django_3, mpmath, dateutil, llvmlite, requests
+, palettable, setuptools, wordcloud, scikitimage, python
+}:
+
+let
+  deps = [
+    sympy numpy pint django_3 mpmath dateutil llvmlite requests
+    palettable setuptools wordcloud scikitimage
+  ];
+  pythonEnv = python.withPackages (p: deps);
+in
+  buildPythonApplication rec {
+    pname = "mathics";
+    version = "1.1.1";
+
+    src = fetchFromGitHub {
+      owner = "mathics";
+      repo = "Mathics";
+      rev = version;
+      sha256 = "sha256-6VCz/pd2kRUkezCoXjqvPYhbzHojHQZ7y//NAFrPHas=";
+    };
+
+    propagatedBuildInputs = deps;
+
+    postPatch = ''
+      substituteInPlace mathics/server.py \
+        --replace "sys.executable, " ""
+    '';
+
+    # We run tests at the `postInstall` stage. This also installs documentation.
+    doCheck = false;
+
+    postInstall = ''
+      rm $out/bin/dmathics*
+
+      # the purpose of the following command is to generate documentation
+      SANDBOX=true python mathics/test.py --keep-going
+
+      for manage in $(find $out -name manage.py); do
+        chmod +x $manage
+        wrapProgram $manage --set PYTHONPATH "$PYTHONPATH:${pythonEnv}/${pythonEnv.sitePackages}"
+      done
+    '';
+
+    disabled = !isPy3k;
+    meta = with lib; {
+      description = "A free, light-weight alternative to Mathematica";
+      homepage = "https://mathics.github.io/";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [ suhr ];
+    };
+  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a9a13aaa6b1f..b387dff57ee2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -374,7 +374,6 @@ mapAliases ({
   marathon = throw "marathon has been removed from nixpkgs, as it's unmaintained"; # added 2020-08-15
   mariadb-client = hiPrio mariadb.client; #added 2019.07.28
   matcha = throw "matcha was renamed to matcha-gtk-theme"; # added 2020-05-09
-  mathics = throw "mathics has been removed from nixpkgs, as it's unmaintained"; # added 2020-08-15
   matrique = spectral; # added 2020-01-27
   mbedtls_1_3 = throw "mbedtls_1_3 is end of life, see https://tls.mbed.org/kb/how-to/upgrade-2.0"; # added 2019-12-08
   mess = mame; # added 2019-10-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c37e6c0985af..3aab4cb4d326 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27951,6 +27951,8 @@ in
   mathematica10 = callPackage ../applications/science/math/mathematica/10.nix { };
   mathematica11 = callPackage ../applications/science/math/mathematica/11.nix { };
 
+  mathics = python3Packages.callPackage ../applications/science/math/mathics { };
+
   metis = callPackage ../development/libraries/science/math/metis {};
 
   nauty = callPackage ../applications/science/math/nauty {};
