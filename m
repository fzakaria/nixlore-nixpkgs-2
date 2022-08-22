From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] gpsd: delete useless line
Date: Mon, 22 Aug 2022 14:48:29 +0000
Message-ID: <187892.patch.4ec615c04444@nixpkgs.nixlore.dev>
In-Reply-To: <187892@nixpkgs.nixlore.dev>
References: <187892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187892/commits/4ec615c04444c31f02b1ba1c94e4f348033e9887
X-GitHub-Login: RyanGibb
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
 
