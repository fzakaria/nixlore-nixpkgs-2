From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-code: fix font
Date: Sun, 29 Jan 2023 04:10:39 +0000
Message-ID: <213295.patch.445a62dc6c0e@nixpkgs.nixlore.dev>
In-Reply-To: <213295@nixpkgs.nixlore.dev>
References: <213295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213295/commits/445a62dc6c0e77e8bfb42809640ddf9787b59c58
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/fira-code/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
index 1ba15dadb112..b0e63835156a 100644
--- a/pkgs/data/fonts/fira-code/default.nix
+++ b/pkgs/data/fonts/fira-code/default.nix
@@ -14,8 +14,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts
-    cp variable_ttf/*-VF.ttf $out/share/fonts/truetype
+    install -Dm644 variable_ttf/*-VF.ttf -t $out/share/fonts/truetype
 
     runHook postInstall
   '';
