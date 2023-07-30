From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.scipy: Set HOME to a writeable directory
Date: Sun, 30 Jul 2023 06:49:58 +0000
Message-ID: <246152.patch.9b5c34b739cb@nixpkgs.nixlore.dev>
In-Reply-To: <246152@nixpkgs.nixlore.dev>
References: <246152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246152/commits/9b5c34b739cbd9d4d92e2cc7785d9b5724c2a6de
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May fix darwin build.
---
 pkgs/development/python-modules/scipy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 8d41b5504e04..516ced19f33a 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -114,6 +114,7 @@ in buildPythonPackage {
     # https://github.com/scipy/scipy/pull/18518#issuecomment-1562350648 And at:
     # https://github.com/scipy/scipy/pull/17965#issuecomment-1560759962
     export XDG_CACHE_HOME=$PWD; mkdir scipy-data
+    export HOME="$(mktemp -d)"
   '' + (lib.concatStringsSep "\n" (lib.mapAttrsToList (d: dpath:
     # Actually copy the datasets
     "cp ${dpath} scipy-data/${d}.dat"
