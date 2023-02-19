From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki2latex: init at 7.45
Date: Sun, 19 Feb 2023 11:05:08 +0000
Message-ID: <217126.patch.bb071c227794@nixpkgs.nixlore.dev>
In-Reply-To: <217126@nixpkgs.nixlore.dev>
References: <217126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217126/commits/bb071c227794c2d72144340731bb1f6bae2f8cd0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mediawiki2latex/default.nix | 52 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/misc/mediawiki2latex/default.nix

diff --git a/pkgs/tools/misc/mediawiki2latex/default.nix b/pkgs/tools/misc/mediawiki2latex/default.nix
new file mode 100644
index 000000000000..17a4d80771bb
--- /dev/null
+++ b/pkgs/tools/misc/mediawiki2latex/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, haskellPackages
+, fetchurl
+, makeWrapper
+, librsvg
+, imagemagick
+}:
+
+haskellPackages.mkDerivation  rec {
+  pname = "mediawiki2latex";
+  version = "7.45";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/wb2pdf/${version}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-Z0ZiEofPdNA/S5ssMS/HZYXJTAaDZvzvZ1+wA/tuHgU=";
+  };
+
+  executableHaskellDepends = with haskellPackages; [
+    HTTP
+    cereal
+    directory-tree
+    file-embed
+    happstack-server
+    http-client
+    http-conduit
+    http-types
+    hxt
+    hxt-http
+    network
+    network-uri
+    strict
+    tagsoup
+    temporary
+    url
+    utf8-string
+    utility-ht
+    word8
+    zip-archive
+  ];
+  isExecutable = true;
+  buildTools = [ makeWrapper ];
+  postInstall = ''
+    wrapProgram $out/bin/mediawiki2latex \
+      --prefix PATH : ${librsvg}/bin \
+      --prefix PATH : ${imagemagick}/bin
+  '';
+
+  homepage = "https://mediawiki2latex.wmflabs.org/";
+  description = "converts MediaWiki markup to LaTeX and generates a PDF.";
+  license = lib.licenses.gpl2Plus;
+  maintainers = with lib.maintainers; [ doronbehar ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87f6a6d595df..a01a85e7c178 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9711,6 +9711,8 @@ with pkgs;
 
   mediawiki = callPackage ../servers/web-apps/mediawiki { };
 
+  mediawiki2latex = callPackage ../tools/misc/mediawiki2latex { };
+
   memtier-benchmark = callPackage ../tools/networking/memtier-benchmark { };
 
   memtest86-efi = callPackage ../tools/misc/memtest86-efi { };
