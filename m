From: "xfnw" <xfnw@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pridecat: init at 92396b11
Date: Sun, 06 Mar 2022 00:23:40 +0000
Message-ID: <162943.patch.c56e5f754210@nixpkgs.nixlore.dev>
In-Reply-To: <162943@nixpkgs.nixlore.dev>
References: <162943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162943/commits/c56e5f75421093fcec210a4b03defffc704d0e89
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pridecat/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/pridecat/default.nix

diff --git a/pkgs/tools/misc/pridecat/default.nix b/pkgs/tools/misc/pridecat/default.nix
new file mode 100644
index 000000000000..082ef23e26ec
--- /dev/null
+++ b/pkgs/tools/misc/pridecat/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "pridecat";
+  version = "92396b11";
+
+  src = fetchFromGitHub {
+    owner = "lunasorcery";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-PyGLbbsh9lFXhzB1Xn8VQ9zilivycGFEIc7i8KXOxj8=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $pname $out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/lunasorcery/pridecat";
+    license = licenses.cc-by-nc-40;
+    description = "Like cat, but more colorful";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ xfnw ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 384e0eae1c87..f1adccbb9dee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6368,6 +6368,8 @@ with pkgs;
     inherit (xorg) libX11;
   };
 
+  pridecat = callPackage ../tools/misc/pridecat { };
+
   pxattr = callPackage ../tools/archivers/pxattr { };
 
   pxz = callPackage ../tools/compression/pxz { };
