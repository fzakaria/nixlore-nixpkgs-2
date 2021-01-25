From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] starship: use promptInit
Date: Mon, 25 Jan 2021 12:11:20 +0000
Message-ID: <110762.patch.130f2fc01107@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/130f2fc011074e637bbf8382389bb551b04df7aa
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/starship/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index 10fceac05e2f..e98caa008895 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
   buildFeatures = if stdenv.isDarwin then [ "battery" ] else [ "default" ];
 
   shells = ["bash" "fish" "zsh"];
-  outputs = ["out"] ++ (map (sh:"interactiveShellInit_${sh}") shells);
+  outputs = ["out"] ++ (map (sh:"promptInit_${sh}") shells);
   postInstall = lib.concatMapStrings (sh: ''
   
     STARSHIP_CACHE=$TMPDIR $out/bin/starship completions ${sh} > starship.${sh}
