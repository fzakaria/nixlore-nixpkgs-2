From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Tue, 27 Dec 2022 21:55:36 +0000
Message-ID: <208029.patch.b26c6b6b82aa@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029/commits/b26c6b6b82aaa0f172f372fccf88d01642e8942b
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 96a67e022694..3848d4221fd9 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -69,6 +69,8 @@ let
         opt = map (x: x.plugin) pluginsPartitioned.right;
       };
 
+      pathDependencies = lib.concatMap (plugin: plugin.pathDependencies or [ ]) requiredPlugins;
+
       pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
       python3Env = python3Packages.python.withPackages (ps:
         [ ps.pynvim ]
@@ -95,7 +97,9 @@ let
       # avoid double wrapping, see comment near finalMakeWrapperArgs
       makeWrapperArgs =
         let
-          binPath = lib.makeBinPath (lib.optionals withRuby [ rubyEnv ] ++ lib.optionals withNodeJs [ nodejs ]);
+          binPath = lib.makeBinPath (pathDependencies
+            ++ lib.optionals withRuby [ rubyEnv ]
+            ++ lib.optionals withNodeJs [ nodejs ]);
 
           hostProviderViml = lib.mapAttrsToList genProviderSettings hostprog_check_table;
 
