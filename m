From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperjam: init at 1.2
Date: Fri, 17 Feb 2023 11:33:10 +0000
Message-ID: <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
In-Reply-To: <216782@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782/commits/4dc6fa5a7685d68cfd027e4ca81d122b34445f27
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/paperjam/default.nix | 47 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/misc/paperjam/default.nix

diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
new file mode 100644
index 000000000000..fb46d80d7c51
--- /dev/null
+++ b/pkgs/applications/misc/paperjam/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  qpdf,
+  libpaper,
+  asciidoc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "paperjam";
+  version = "1.2";
+
+  src = fetchgit {
+    url = "git://git.ucw.cz/paperjam.git";
+    #rev = "v${finalAttrs.version}";
+    # this is v1.2 + build fix
+    rev = "65444824e308470f49b5e4f98fd1763b7da3bd24";
+    hash = "sha256-AMoSiHDKbnVtmNR07sniXruVKH7p/Pl5aey4SF8aMWA=";
+  };
+
+  buildInputs = [
+    qpdf
+    libpaper
+    asciidoc
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    # prevent real build date which is impure
+    "BUILD_DATE=\\<unknown\\>"
+    "BUILD_COMMIT=${finalAttrs.src.rev}"
+  ];
+
+  meta = {
+    homepage = "https://mj.ucw.cz/sw/paperjam/";
+    description = "A program for transforming PDF files";
+    longDescription = ''
+      PaperJam is a program for transforming PDF files. It can re-arrange
+      pages, scale and rotate them, put multiple pages on a single sheet, draw
+      cropmarks, and many other tricks.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ vojta001 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 418a9422a95c..9c9e8cdeb273 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11582,6 +11582,8 @@ with pkgs;
 
   pamtester = callPackage ../tools/security/pamtester { };
 
+  paperjam = callPackage ../applications/misc/paperjam { };
+
   paperless-ngx = callPackage ../applications/office/paperless-ngx { };
 
   paperoni = callPackage ../tools/text/paperoni { };
