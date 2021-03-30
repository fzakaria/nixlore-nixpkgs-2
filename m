From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] kakounePlugins.kak-tree: init at 2021-01-24
Date: Tue, 30 Mar 2021 20:28:33 +0000
Message-ID: <118109.patch.c0804721e82a@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/c0804721e82afee0611707f353416c6801723673
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix           | 13 +++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names    |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 278ab3bfcef8..574c58c54506 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -51,6 +51,19 @@ let
     meta.homepage = "https://github.com/andreyorst/fzf.kak/";
   };
 
+  kak-tree = buildKakounePluginFrom2Nix {
+    pname = "kak-tree";
+    version = "2021-01-24";
+    src = fetchFromGitHub {
+      owner = "ul";
+      repo = "kak-tree";
+      rev = "863924d21c7bba970b33faab84ff12136ff4ad1a";
+      sha256 = "0nsq2qnli8zsvqxgwwrlizcdk9i2013cxc11xssakrvqylx4wbi2";
+      fetchSubmodules = true;
+    };
+    meta.homepage = "https://github.com/ul/kak-tree/";
+  };
+
   kakoune-buffer-switcher = buildKakounePluginFrom2Nix {
     pname = "kakoune-buffer-switcher";
     version = "2020-12-27";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index b37b00069bf7..3038a08c3180 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -24,3 +24,4 @@ occivink/kakoune-buffer-switcher
 occivink/kakoune-gdb
 occivink/kakoune-snippets
 occivink/kakoune-vertical-selection
+ul/kak-tree
