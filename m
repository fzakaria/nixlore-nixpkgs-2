From: "Akshat Agarwal" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxPlugins.dracula: init at unstable-2020-10-08
Date: Sat, 10 Oct 2020 18:30:19 +0000
Message-ID: <100169.patch.8693f527a2f1@nixpkgs.nixlore.dev>
In-Reply-To: <100169@nixpkgs.nixlore.dev>
References: <100169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100169/commits/8693f527a2f112997d16e32b0ca43057d8aa530d
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 8efa0000da7b..a0238f883b96 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -184,13 +184,24 @@ in rec {
     };
   };
 
+  dracula = mkDerivation rec {
+    pluginName = "dracula";
+    version = "unstable-2020-10-08";
+    src = pkgs.fetchFromGitHub {
+      owner = "dracula";
+      repo = "tmux";
+      rev = "8cf490184259bd423571415d4d73a20d8fb1850b";
+      sha256 = "1x7v55z1ljq0757b6xsy1rxp598k3p53pcwx0pasb7ispbs1jjir";
+    };
+  };
+
   nord = mkDerivation rec {
     pluginName = "nord";
     version = "0.3.0";
     src = pkgs.fetchFromGitHub {
       owner = "arcticicestudio";
       repo = "nord-tmux";
-      rev = "v${version}";
+      rev = "8cf490184259bd423571415d4d73a20d8fb1850b";
       sha256 = "14xhh49izvjw4ycwq5gx4if7a0bcnvgsf3irywc3qps6jjcf5ymk";
     };
   };
