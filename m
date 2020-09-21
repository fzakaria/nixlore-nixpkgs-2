From: "buffet" <niclas@countingsort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakounePlugins.kakoune-gdb: init at 2019-11-24
Date: Mon, 21 Sep 2020 13:30:25 +0000
Message-ID: <98394.patch.eec358656161@nixpkgs.nixlore.dev>
In-Reply-To: <98394@nixpkgs.nixlore.dev>
References: <98394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98394/commits/eec3586561617e72b03308f372507194774d7e10
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/default.nix       |  1 +
 .../editors/kakoune/plugins/kakoune-gdb.nix   | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/editors/kakoune/plugins/kakoune-gdb.nix

diff --git a/pkgs/applications/editors/kakoune/plugins/default.nix b/pkgs/applications/editors/kakoune/plugins/default.nix
index 3926973f7ead..ab44c430088d 100644
--- a/pkgs/applications/editors/kakoune/plugins/default.nix
+++ b/pkgs/applications/editors/kakoune/plugins/default.nix
@@ -8,6 +8,7 @@
   kak-auto-pairs = pkgs.callPackage ./kak-auto-pairs.nix { };
   kak-buffers = pkgs.callPackage ./kak-buffers.nix { };
   kak-fzf = pkgs.callPackage ./kak-fzf.nix { };
+  kakoune-gdb = pkgs.callPackage ./kakoune-gdb.nix { };
   kak-plumb = pkgs.callPackage ./kak-plumb.nix { };
   kak-powerline = pkgs.callPackage ./kak-powerline.nix { };
   kak-prelude = pkgs.callPackage ./kak-prelude.nix { };
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-gdb.nix b/pkgs/applications/editors/kakoune/plugins/kakoune-gdb.nix
new file mode 100644
index 000000000000..c7f6f791dc10
--- /dev/null
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-gdb.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  name = "kakoune-gdb";
+  version = "2019-11-24";
+
+  src = fetchFromGitHub {
+    owner = "occivink";
+    repo = name;
+    rev = "57e2467e00a907d2bea798b66c56dcb5c1112efd";
+    sha256 = "06djnkfjawfakh14gsg3bxj301yxkc8i6v02yzdaha1j4287lpra";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/kak/autoload/plugins
+    cp gdb.kak $out/share/kak/autoload/plugins
+    cp gdb-output-handler.perl $out/share/kak/autoload/plugins
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A gdb integration plugin";
+    homepage = "https://nixos.org/manual/nixpkgs/stable/";
+    license = licenses.unlicense;
+    platform = platforms.all;
+    maintainers = with maintainers; [ buffet ];
+  };
+}
