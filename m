From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] @pennae suggestion: https://github.com/NixOS/nixpkgs/pull/225921#issuecomment-1510379424
Date: Wed, 12 Apr 2023 17:27:35 +0000
Message-ID: <225921.patch.f7871504b674@nixpkgs.nixlore.dev>
In-Reply-To: <225921@nixpkgs.nixlore.dev>
References: <225921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225921/commits/f7871504b674d64e25206d2cbc4f153f8ddd2cb6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile    | 3 +++
 doc/default.nix | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/doc/Makefile b/doc/Makefile
index ee98a3ee9213..208f23f5023a 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -19,6 +19,9 @@ pandoc_flags = --extract-media=$(pandoc_media_dir) \
 .PHONY: all
 all: validate format out/html/index.html out/epub/manual.epub
 
+.PHONY: render-md
+render-md: ${MD_TARGETS}
+
 .PHONY: debug
 debug:
 	nix-shell --run "xmloscopy --docbook5 ./manual.xml ./manual-full.xml"
diff --git a/doc/default.nix b/doc/default.nix
index ac405c379038..4f55c95a04c1 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -20,6 +20,10 @@ in pkgs.stdenv.mkDerivation {
     ln -s ${doc-support} ./doc-support/result
   '';
 
+  preBuild = ''
+    make -j$NIX_BUILD_CORES render-md
+  '';
+
   installPhase = ''
     dest="$out/share/doc/nixpkgs"
     mkdir -p "$(dirname "$dest")"
