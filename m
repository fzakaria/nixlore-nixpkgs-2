From: "Moises Nessim" <moises.nessim@topmanage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move to backup file to change LICENSE to lowercase.
Date: Tue, 03 Nov 2020 04:18:07 +0000
Message-ID: <102579.patch.258bae917a76@nixpkgs.nixlore.dev>
In-Reply-To: <102579@nixpkgs.nixlore.dev>
References: <102579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102579/commits/258bae917a76e393beb4d7409b616498aae39d91
X-GitHub-Login: moinessim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/msbuild/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
index aea215cc927d..1b805df95a08 100644
--- a/pkgs/development/tools/build-managers/msbuild/default.nix
+++ b/pkgs/development/tools/build-managers/msbuild/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     nuget sources Add -Name nixos -Source $(pwd)/nixos
 
     # license check is case sensitive
-    mv LICENSE license
+    mv LICENSE license.bak && mv license.bak license
 
     mkdir -p artifacts
     unzip ${xplat} -d artifacts
