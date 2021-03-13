From: "Nicole Prindle" <nprindle18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxPlugins: re-add mkTmuxPlugin
Date: Sat, 13 Mar 2021 01:47:45 +0000
Message-ID: <116126.patch.e4ec2b7c5f27@nixpkgs.nixlore.dev>
In-Reply-To: <116126@nixpkgs.nixlore.dev>
References: <116126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116126/commits/e4ec2b7c5f270665aba225ec711fc5107bb9369c
X-GitHub-Login: kanwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkTmuxPlugin` was removed from `tmuxPlugins` in #115718 while changing
the name from `mkDerivation`; this reintroduces it under the new name.
---
 pkgs/misc/tmux-plugins/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 8cb02185f17d..d733627fd6cd 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -49,6 +49,8 @@ let
     }));
 
 in rec {
+  inherit mkTmuxPlugin;
+
   battery = mkTmuxPlugin {
     pluginName = "battery";
     version = "unstable-2019-07-04";
