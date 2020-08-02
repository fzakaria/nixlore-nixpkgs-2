From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flip: init at v1.40-pre
Date: Sun, 02 Aug 2020 03:34:05 +0000
Message-ID: <94508.patch.f1d6d2411cc0@nixpkgs.nixlore.dev>
In-Reply-To: <94508@nixpkgs.nixlore.dev>
References: <94508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94508/commits/f1d6d2411cc09280c580581e99faea3b6913ccec
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 ++++++
 pkgs/tools/misc/flips/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/flips/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b2c8ff1f4954..fd739a8b6512 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2086,6 +2086,12 @@
     githubId = 8852888;
     name = "David Izquierdo";
   };
+  djanatyn = {
+    email = "djanatyn@gmail.com";
+    github = "djanatyn";
+    githubId = 523628;
+    name = "Jonathan Strickland";
+  };
   Dje4321 = {
     email = "dje4321@gmail.com";
     github = "dje4321";
diff --git a/pkgs/tools/misc/flips/default.nix b/pkgs/tools/misc/flips/default.nix
new file mode 100644
index 000000000000..694ac7151f09
--- /dev/null
+++ b/pkgs/tools/misc/flips/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, gtk3, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  pname = "flips";
+  version = "v1.40-pre";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "Alcaro";
+    repo = "Flips";
+    rev = "3489a85fbf86e9d4ef5e42a6cdf9ec5dd649e50b";
+    sha256 = "0ghlg80dwd9cjp86wxf63639g9p7cn9dxflgbq4q5m76yqbws7qb";
+  };
+
+  buildInputs = [ gtk3 pkgconfig ];
+
+  postBuild = "mkdir -p $out/bin && mv flips $out/bin";
+  dontInstall = true;
+
+  meta = with stdenv.lib; {
+    description = "A patcher for IPS and BPS files";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.djanatyn ];
+    homepage = "https://www.romhacking.net/utilities/1040/";
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cb552e7c78a..6c42965b743a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -986,6 +986,8 @@ in
 
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
+  flips = callPackage ../tools/misc/flips { };
+
   genpass = callPackage ../tools/security/genpass { };
 
   genymotion = callPackage ../development/mobile/genymotion { };
