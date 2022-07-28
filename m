From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpsd: delete useless line
Date: Thu, 28 Jul 2022 13:42:53 +0000
Message-ID: <183323.patch.8ae5ac153f61@nixpkgs.nixlore.dev>
In-Reply-To: <183323@nixpkgs.nixlore.dev>
References: <183323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183323/commits/8ae5ac153f6143b3f74b7d80d29301be6be0390f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 789e6f13153dfddaf73da7f75d70c376d0665040)
---
 pkgs/servers/gpsd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
index ab6d9fef5eda..2bf07ff70aaa 100644
--- a/pkgs/servers/gpsd/default.nix
+++ b/pkgs/servers/gpsd/default.nix
@@ -109,7 +109,6 @@ stdenv.mkDerivation rec {
 
   # remove binaries for x-less install because xgps sconsflag is partially broken
   postFixup = ''
-    ${if guiSupport then "" else "rm -f $out/bin/xgps*"}
     wrapPythonProgramsIn $out/bin "$out $pythonPath"
   '';
 
