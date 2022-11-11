From: "jan Sena" <mi-jan-sena@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sitelen-seli-kiwen: init at 1.1
Date: Fri, 11 Nov 2022 19:54:00 +0000
Message-ID: <200747.patch.5fe73c10bea8@nixpkgs.nixlore.dev>
In-Reply-To: <200747@nixpkgs.nixlore.dev>
References: <200747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200747/commits/5fe73c10bea8f6976fe541f291c91b548ef63462
X-GitHub-Login: jn-sena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../data/fonts/sitelen-seli-kiwen/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/data/fonts/sitelen-seli-kiwen/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8c4f46102b1..755a691b2ca9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6206,6 +6206,12 @@
     githubId = 2588851;
     name = "Jan Solanti";
   };
+  jan-senaa = {
+    email = "mi-jan-sena@proton.me";
+    github = "jan-senaa";
+    githubId = 45771313;
+    name = "jan Sena";
+  };
   jappie = {
     email = "jappieklooster@hotmail.com";
     github = "jappeace";
diff --git a/pkgs/data/fonts/sitelen-seli-kiwen/default.nix b/pkgs/data/fonts/sitelen-seli-kiwen/default.nix
new file mode 100644
index 000000000000..1da5733f0fbe
--- /dev/null
+++ b/pkgs/data/fonts/sitelen-seli-kiwen/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sitelen-seli-kiwen";
+  version = "1.1";
+
+  src = fetchzip {
+    url = "https://github.com/kreativekorp/sitelen-seli-kiwen/raw/6f11eb55061ad7e1a5b9cb86e509a364986d04d9/sitelenselikiwen.zip";
+    sha256 = "sha256-pNFBdXJRrMXiobno65tTaXcWgvYd3Dlte023lu0A6DI=";
+    stripRoot = false;
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm755 -t $out/share/fonts/truetype *.ttf
+  '';
+
+  meta = with lib; {
+    description = "handwritten sitelen pona font";
+    homepage = "https://github.com/kreativekorp/sitelen-seli-kiwen";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [ maintainers.jan-senaa ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bf2278910d0..95ce1a00c328 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26900,6 +26900,8 @@ with pkgs;
 
   sil-padauk = callPackage ../data/fonts/sil-padauk { };
 
+  sitelen-seli-kiwen = callPackage ../data/fonts/sitelen-seli-kiwen { };
+
   snap7 = callPackage ../development/libraries/snap7 {};
 
   snowblind = callPackage ../data/themes/snowblind { };
