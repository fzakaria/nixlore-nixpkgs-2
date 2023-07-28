From: "Dominik Chrastecky" <dominik@chrastecky.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gog-downloader: init at 1.2.3
Date: Fri, 28 Jul 2023 23:14:03 +0000
Message-ID: <245971.patch.c4f2ed207d8e@nixpkgs.nixlore.dev>
In-Reply-To: <245971@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971/commits/c4f2ed207d8ed1de68cb0b6b9e58b9d34504adba
X-GitHub-Login: RikudouSage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/gog-downloader/default.nix | 40 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/games/gog-downloader/default.nix

diff --git a/pkgs/tools/games/gog-downloader/default.nix b/pkgs/tools/games/gog-downloader/default.nix
new file mode 100644
index 000000000000..99d1a5972941
--- /dev/null
+++ b/pkgs/tools/games/gog-downloader/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl, makeWrapper, lib, php }:
+
+let
+  pname = "gog-downloader";
+  version = "1.2.3";
+  hash = "0kv09vmrz6dcjvaf2sw89cpb14wdr01r1kkzg84szfxwzr5bcc9p";
+in
+stdenv.mkDerivation {
+  inherit pname version hash;
+
+  src = fetchurl {
+    url = "https://github.com/RikudouSage/GogDownloader/releases/download/v${version}/gog-downloader";
+    sha256 = hash;
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -D $src $out/share/gog-downloader
+    makeWrapper ${php}/bin/php $out/bin/gog-downloader --add-flags "$out/share/gog-downloader"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/RikudouSage/GogDownloader/releases/tag/v${version}";
+    description = "GOG games downloader";
+    longDescription = ''
+      GOG downloader is a tool for downloading game installers of games
+      you own on GOG. Supports various filters and options to fine-tune
+      your downloads.
+    '';
+    license = licenses.mit;
+    homepage = "https://github.com/RikudouSage/GogDownloader";
+    maintainers = [maintainers.rikudou];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ffe2f23417a..6c55e909a89f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41527,4 +41527,6 @@ with pkgs;
 
   wttrbar = callPackage ../applications/misc/wttrbar { };
 
+  gog-downloader = callPackage ../tools/games/gog-downloader { };
+
 }
