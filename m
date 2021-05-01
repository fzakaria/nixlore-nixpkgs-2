From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils: pynvim is disabled with python < 3.4
Date: Sat, 01 May 2021 18:46:11 +0000
Message-ID: <121419.patch.99b0140a72e9@nixpkgs.nixlore.dev>
In-Reply-To: <121419@nixpkgs.nixlore.dev>
References: <121419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121419/commits/99b0140a72e93ad8162846f3c02b123f8143b08d
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index d992ccd3f6a4..0b0e79557439 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -50,8 +50,7 @@ let
 
       pluginPython2Packages = getDeps "pythonDependencies" requiredPlugins;
       python2Env = pythonPackages.python.withPackages (ps:
-        [ ps.pynvim ]
-        ++ (extraPython2Packages ps)
+           (extraPython2Packages ps)
         ++ (lib.concatMap (f: f ps) pluginPython2Packages));
 
       pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
