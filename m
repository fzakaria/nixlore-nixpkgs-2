From: "Ken Matsui" <26405363+ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpm: add missing `runHook` for `installPhase`
Date: Sat, 16 Jul 2022 08:32:52 +0000
Message-ID: <181701.patch.26de13a45c5b@nixpkgs.nixlore.dev>
In-Reply-To: <181701@nixpkgs.nixlore.dev>
References: <181701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181701/commits/26de13a45c5b70b3958b7d1b62b69c0a62b7f7b5
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cpm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/cpm/default.nix b/pkgs/development/tools/cpm/default.nix
index 1f8b93358177..cb707cb7b782 100644
--- a/pkgs/development/tools/cpm/default.nix
+++ b/pkgs/development/tools/cpm/default.nix
@@ -19,8 +19,12 @@ stdenvNoCC.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p ${placeholder "out"}/share/cpm/
     cp ./cmake/CPM.cmake ${placeholder "out"}/share/cpm/
+
+    runHook postInstall
   '';
 
   meta = with lib; {
