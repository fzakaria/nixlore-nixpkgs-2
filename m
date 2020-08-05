From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libreoffice: Templates for LibreOffice Impress
Date: Wed, 05 Aug 2020 20:21:44 +0000
Message-ID: <94753.patch.1addaca200cc@nixpkgs.nixlore.dev>
In-Reply-To: <94753@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753/commits/1addaca200cc60b18ae6b475153157cbb76ea4bc
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/plugins.nix            | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/office/libreoffice/plugins.nix

diff --git a/pkgs/applications/office/libreoffice/plugins.nix b/pkgs/applications/office/libreoffice/plugins.nix
new file mode 100644
index 000000000000..7d044e83b24b
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/plugins.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, ruby.devEnv, zip }:
+
+stdenv.mkDerivation rec {
+  pname = "libreoffice-impress-templates";
+  version = "2.2";
+
+  src = fetchFromGitHub {
+    owner = "dohliam";
+    repo = "libreoffice-impress-templates";
+    rev = "v${version}";
+    sha256 = "1kgxzm70rn071w6w7jjbasyvpf6jxsldl6c1gszdp1fzhv15qj0p";
+  };
+
+  nativeBuildInputs = [ ruby, zip ];
+
+  patchPhase = ''
+    patchShebangs scripts/repack_otp.rb
+  ''
+
+  installPhase = ''
+    EXCLUDE_DEFAULTS=/beehive/|/blue-curve/|/classy-red/|/clean-inspiration/|/dna/|/focus/|/impress/|/lights/|/nature-illustration/|/metropolis/|/pencil/|/piano/|/portfolio/|/progress/
+    TEMPLATES=($(ls -d1 */*/ | grep -Ev "$EXCLUDE_DEFAULTS"))
+    ./scripts/repack_otp.rb ${TEMPLATES[@]}
+    mkdir -p $out/share/template/common/presnt
+    install -vDm755 */*.otp $out/share/template/common/presnt/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/dohliam/libreoffice-impress-templates";
+    description = "Templates for LibreOffice Impress";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ louisdk1 ];
+  };
+
+};
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dcf97a211de..04647440759e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24835,6 +24835,8 @@ in
   });
   libreoffice-still-unwrapped = libreoffice-still.libreoffice;
 
+  libreofficePlugins = callPackage ../applications/office/libreoffice/plugins.nix { };
+
   libvmi = callPackage ../development/libraries/libvmi { };
 
   lifelines = callPackage ../applications/misc/lifelines { };
