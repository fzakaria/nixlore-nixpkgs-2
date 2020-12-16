From: "Malte Voos" <malte@malvo.ml>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakounePlugins.kak-connect: init at 2020-11-01
Date: Wed, 16 Dec 2020 14:49:18 +0000
Message-ID: <107034.patch.ebed6b77ecf1@nixpkgs.nixlore.dev>
In-Reply-To: <107034@nixpkgs.nixlore.dev>
References: <107034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107034/commits/ebed6b77ecf18da91d7bf4474ef0275d3c28bf15
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../editors/kakoune/plugins/default.nix       |  1 +
 .../editors/kakoune/plugins/kak-connect.nix   | 31 +++++++++++++++++++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/kakoune/plugins/kak-connect.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bc1cf0f8b8f8..ef6833c06bb2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5412,6 +5412,12 @@
     githubId = 115218;
     name = "Felix Richter";
   };
+  malvo = {
+    email = "malte@malvo.ml";
+    github = "malte-v";
+    githubId = 34393802;
+    name = "Malte Voos";
+  };
   malyn = {
     email = "malyn@strangeGizmo.com";
     github = "malyn";
diff --git a/pkgs/applications/editors/kakoune/plugins/default.nix b/pkgs/applications/editors/kakoune/plugins/default.nix
index 168c1d06b31e..9b038dd56831 100644
--- a/pkgs/applications/editors/kakoune/plugins/default.nix
+++ b/pkgs/applications/editors/kakoune/plugins/default.nix
@@ -7,6 +7,7 @@
   kak-ansi = pkgs.callPackage ./kak-ansi.nix { };
   kak-auto-pairs = pkgs.callPackage ./kak-auto-pairs.nix { };
   kak-buffers = pkgs.callPackage ./kak-buffers.nix { };
+  kak-connect = pkgs.callPackage ./kak-connect.nix { };
   kak-fzf = pkgs.callPackage ./kak-fzf.nix { };
   kak-plumb = pkgs.callPackage ./kak-plumb.nix { };
   kak-powerline = pkgs.callPackage ./kak-powerline.nix { };
diff --git a/pkgs/applications/editors/kakoune/plugins/kak-connect.nix b/pkgs/applications/editors/kakoune/plugins/kak-connect.nix
new file mode 100644
index 000000000000..be2581f09fa3
--- /dev/null
+++ b/pkgs/applications/editors/kakoune/plugins/kak-connect.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub }:
+stdenv.mkDerivation {
+  name = "kak-connect";
+  version = "2020-11-01";
+  src = fetchFromGitHub {
+    owner = "alexherbo2";
+    repo = "connect.kak";
+    rev = "5ad59e5201d21ac1221be7c373bd25623efe8337";
+    sha256 = "14vj55fgl7v3iyds1n0z2wsc9kh1cfnh1xl6k02wzbkdwiv7pyqw";
+  };
+
+  patchPhase = ''
+    patchShebangs bin
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/kak/autoload/plugins
+    cp -r rc $out/share/kak/autoload/plugins/connect
+    cp -r bin $out/bin
+  '';
+
+  meta = with stdenv.lib;
+  { description = "Kakoune extension to connect a program to Kakoune clients";
+    homepage = "https://github.com/alexherbo2/connect.kak";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ malvo ];
+    platform = platforms.all;
+  };
+}
