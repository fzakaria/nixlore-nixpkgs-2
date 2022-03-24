From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lfimg: init at 87b1f6b
Date: Thu, 24 Mar 2022 02:11:34 +0000
Message-ID: <165544.patch.40717afe6046@nixpkgs.nixlore.dev>
In-Reply-To: <165544@nixpkgs.nixlore.dev>
References: <165544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165544/commits/40717afe604693439afb64fdbb674ff557602f4a
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lfimg/default.nix | 57 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/tools/misc/lfimg/default.nix

diff --git a/pkgs/tools/misc/lfimg/default.nix b/pkgs/tools/misc/lfimg/default.nix
new file mode 100644
index 000000000000..75d207141d43
--- /dev/null
+++ b/pkgs/tools/misc/lfimg/default.nix
@@ -0,0 +1,57 @@
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, ueberzug
+, lf
+, makeWrapper
+, ffmpegthumbnailer
+, imagemagick
+, wkhtmltopdf
+, epub-thumbnailer
+, poppler_utils
+, chafa
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "lfimg";
+  version = "87b1f6b";
+
+  src = fetchFromGitHub {
+    owner = "cirala";
+    repo = pname;
+    rev = version;
+    sha256 = "0ykjhvl3yd8mwaf1vpz6wa0zph7ahn5pw88dk8vy62wm0d6aajgg";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 lfrun $out/bin/lfrun
+
+    wrapProgram $out/bin/lfrun \
+        --prefix PATH : ${lib.makeBinPath [
+            ueberzug
+            lf
+            ffmpegthumbnailer
+            imagemagick
+            wkhtmltopdf
+            epub-thumbnailer
+            poppler_utils
+            chafa
+          ]}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/cirala/lfimg";
+    description = "Image preview support for lf (list files) using Überzug";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ atila ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc1e42fefb73..3e35c94d2258 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7198,6 +7198,8 @@ with pkgs;
 
   lf = callPackage ../tools/misc/lf {};
 
+  lfimg = callPackage ../tools/misc/lfimg { };
+
   lha = callPackage ../tools/archivers/lha { };
 
   lhasa = callPackage ../tools/compression/lhasa {};
