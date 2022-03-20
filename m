From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vim_configurable: drop patchelf
Date: Sun, 20 Mar 2022 17:02:28 +0000
Message-ID: <164994.patch.e6ff028cfa99@nixpkgs.nixlore.dev>
In-Reply-To: <164994@nixpkgs.nixlore.dev>
References: <164994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994/commits/e6ff028cfa9990336a9ae4ee094c1513d7796d83
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to change the RPATH even with all features enabled.
---
 pkgs/applications/editors/vim/configurable.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index b436c5db5b2d..bc317b91597e 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -175,10 +175,6 @@ in stdenv.mkDerivation rec {
   postInstall = ''
     ln -s $out/bin/vim $out/bin/vi
   '' + lib.optionalString stdenv.isLinux ''
-    patchelf --set-rpath \
-      "$(patchelf --print-rpath $out/bin/vim):${lib.makeLibraryPath buildInputs}" \
-      "$out"/bin/vim
-
     ln -sfn '${nixosRuntimepath}' "$out"/share/vim/vimrc
   '';
 
