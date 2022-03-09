From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccsymbols: init at 2020-04-19
Date: Wed, 09 Mar 2022 13:48:58 +0000
Message-ID: <163448.patch.280c44a06c44@nixpkgs.nixlore.dev>
In-Reply-To: <163448@nixpkgs.nixlore.dev>
References: <163448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163448/commits/280c44a06c44c547cd1efb6b752770f1a5dc9b36
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ccsymbols/default.nix | 32 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/data/fonts/ccsymbols/default.nix

diff --git a/pkgs/data/fonts/ccsymbols/default.nix b/pkgs/data/fonts/ccsymbols/default.nix
new file mode 100644
index 000000000000..a32d35a08852
--- /dev/null
+++ b/pkgs/data/fonts/ccsymbols/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchurl, unzip }:
+
+let
+  pname = "ccsymbols";
+  version = "2020-04-19";
+in
+
+fetchurl rec {
+  name = "${pname}-${version}";
+
+  url = "https://www.ctrl.blog/file/${version}_cc-symbols.zip";
+  sha256 = "sha256-mrNgTS6BAVJrIz9fHOjf8pkSbZtZ55UjyoL9tQ1fiA8=";
+  recursiveHash = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  downloadToTemp = true;
+  postFetch = ''
+    mkdir -p "$out/share/fonts/ccsymbols"
+    unzip -d "$out/share/fonts/ccsymbols" "$downloadedFile"
+  '';
+
+  passthru = { inherit pname version; };
+
+  meta = with lib; {
+    description = "Creative Commons symbol font";
+    homepage = "https://www.ctrl.blog/entry/creative-commons-unicode-fallback-font.html";
+    maintainers = with maintainers; [ qyliss ];
+    license = licenses.publicDomain;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f67784bbe438..18cf11700bee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23519,6 +23519,8 @@ with pkgs;
 
   cascadia-code = callPackage ../data/fonts/cascadia-code { };
 
+  ccsymbols = callPackage ../data/fonts/ccsymbols { };
+
   charis-sil = callPackage ../data/fonts/charis-sil { };
 
   cherry = callPackage ../data/fonts/cherry { inherit (xorg) fonttosfnt mkfontdir; };
