From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope_i18n: remove due to prolonged breakage
Date: Thu, 13 Aug 2020 16:24:08 +0000
Message-ID: <95351.patch.e730c92dd794@nixpkgs.nixlore.dev>
In-Reply-To: <95351@nixpkgs.nixlore.dev>
References: <95351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95351/commits/e730c92dd7943e031a0158bb6f05b1759aea608b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope_i18n/default.nix      | 27 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zope_i18n/default.nix

diff --git a/pkgs/development/python-modules/zope_i18n/default.nix b/pkgs/development/python-modules/zope_i18n/default.nix
deleted file mode 100644
index 662188db153e..000000000000
--- a/pkgs/development/python-modules/zope_i18n/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchPypi
-, pytz
-, zope_component
-}:
-
-buildPythonPackage rec {
-  pname = "zope.i18n";
-  version = "4.7.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "9fcc1adb4e5f6188769ab36f6f40a59b567bb5eef91f714584e0dfd0891be5d0";
-  };
-
-  propagatedBuildInputs = [ pytz zope_component ];
-
-  meta = with stdenv.lib; {
-    homepage = "https://github.com/zopefoundation/zope.i18n";
-    description = "Zope Internationalization Support";
-    license = licenses.zpl20;
-    maintainers = with maintainers; [ goibhniu ];
-    broken = true;
-  };
-
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4ad9f1669d3..667f1726311f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7667,8 +7667,6 @@ in {
 
   zope-hookable = callPackage ../development/python-modules/zope-hookable { };
 
-  zope_i18n = callPackage ../development/python-modules/zope_i18n { };
-
   zope_i18nmessageid = callPackage ../development/python-modules/zope_i18nmessageid { };
 
   zope_interface = callPackage ../development/python-modules/zope_interface { };
