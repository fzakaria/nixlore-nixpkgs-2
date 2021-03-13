From: "Nicole Prindle" <nprindle18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxPlugins: add error message for mkDerivation
Date: Sat, 13 Mar 2021 01:47:46 +0000
Message-ID: <116126.patch.6413bc090c15@nixpkgs.nixlore.dev>
In-Reply-To: <116126@nixpkgs.nixlore.dev>
References: <116126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116126/commits/6413bc090c15b68b5b8632a320cc57dcbe9da8a1
X-GitHub-Login: kanwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmuxPlugins.mkDerivation was renamed to tmuxPlugins.mkTmuxPlugin; we
should fail explicitly for anyone using the old function.
---
 pkgs/misc/tmux-plugins/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index d733627fd6cd..6529ac4bfbb0 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -51,6 +51,8 @@ let
 in rec {
   inherit mkTmuxPlugin;
 
+  mkDerivation = throw "tmuxPlugins.mkDerivation is deprecated, use tmuxPlugins.mkTmuxPlugin instead"; # added 2021-03-14
+
   battery = mkTmuxPlugin {
     pluginName = "battery";
     version = "unstable-2019-07-04";
