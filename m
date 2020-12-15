From: "Kyle Ondy" <kyle@ondy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tmuxPlugins.tmux-fzf: fix: declare entry-point
Date: Tue, 15 Dec 2020 03:17:36 +0000
Message-ID: <106941.patch.59dc0f0b1ec2@nixpkgs.nixlore.dev>
In-Reply-To: <106941@nixpkgs.nixlore.dev>
References: <106941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106941/commits/59dc0f0b1ec281f1dde878880cfadeb3112d62a9
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change somehow escaped me when I was iterating on  #95275.
---
 pkgs/misc/tmux-plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 28ac5e6f91f5..92af02596c9c 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -448,6 +448,7 @@ in rec {
   tmux-fzf = mkDerivation {
     pluginName = "tmux-fzf";
     version = "unstable-2020-11-23";
+    rtpFilePath = "main.tmux";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "tmux-fzf";
