From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] loxodo: broken removed
Date: Fri, 15 Oct 2021 19:20:34 +0000
Message-ID: <141794.patch.feebf0d8967e@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794/commits/feebf0d8967e11c2178f058f8bb4c95ca689fae1
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/loxodo/default.nix | 37 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/applications/misc/loxodo/default.nix

diff --git a/pkgs/applications/misc/loxodo/default.nix b/pkgs/applications/misc/loxodo/default.nix
deleted file mode 100644
index 65f9a9f0f17e..000000000000
--- a/pkgs/applications/misc/loxodo/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, python27Packages, fetchgit }:
-let
-  py = python27Packages;
-  python = py.python;
-in
-py.buildPythonApplication {
-  name = "loxodo-0.20150124";
-
-  src = fetchgit {
-    url = "https://github.com/sommer/loxodo.git";
-    rev = "6c56efb4511fd6f645ad0f8eb3deafc8071c5795";
-    sha256 = "1cg0dfcv57ps54f1a0ksib7hgkrbdi9q699w302xyyfyvjcb5dd2";
-  };
-
-  propagatedBuildInputs = with py; [ wxPython ];
-
-  postInstall = ''
-    mv $out/bin/loxodo.py $out/bin/loxodo
-    mkdir -p $out/share/applications
-    cat > $out/share/applications/loxodo.desktop <<EOF
-    [Desktop Entry]
-    Type=Application
-    Exec=$out/bin/loxodo
-    Icon=$out/lib/${python.libPrefix}/site-packages/resources/loxodo-icon.png
-    Name=Loxodo
-    GenericName=Password Vault
-    Categories=Application;Other;
-    EOF
-  '';
-
-  meta = with lib; {
-    description = "A Password Safe V3 compatible password vault";
-    homepage = "https://www.christoph-sommer.de/loxodo/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ded7dbe3cf6f..dffbea1416fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26122,8 +26122,6 @@ with pkgs;
 
   losslesscut-bin = callPackage ../applications/video/losslesscut-bin { };
 
-  loxodo = callPackage ../applications/misc/loxodo { };
-
   lsd2dsl = libsForQt5.callPackage ../applications/misc/lsd2dsl { };
 
   lrzsz = callPackage ../tools/misc/lrzsz { };
