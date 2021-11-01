From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-daemon: fix collision warning of bash completions
Date: Mon, 01 Nov 2021 21:00:11 +0000
Message-ID: <144154.patch.8fb606c8a89e@nixpkgs.nixlore.dev>
In-Reply-To: <144154@nixpkgs.nixlore.dev>
References: <144154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144154/commits/8fb606c8a89ea087b8297a8cfe12a96add0c132b
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash completions installed by nix-bash-completions and nixos-container
try to install "/share/bash-completion/completions/nixos-container".
---
 nixos/modules/services/misc/nix-daemon.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index d04937004777..ebe2b57fe3e2 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -529,7 +529,9 @@ in
       [ nix
         pkgs.nix-info
       ]
-      ++ optional (config.programs.bash.enableCompletion && !versionAtLeast nixVersion "2.4pre") pkgs.nix-bash-completions;
+      ++ optional
+        (config.programs.bash.enableCompletion && !versionAtLeast nixVersion "2.4pre")
+        (mkAfter pkgs.nix-bash-completions);
 
     environment.etc."nix/nix.conf".source = nixConf;
 
