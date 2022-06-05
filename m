From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iosevka: set home directory in build phase
Date: Sun, 05 Jun 2022 20:45:52 +0000
Message-ID: <176471.patch.50687b9a9e1b@nixpkgs.nixlore.dev>
In-Reply-To: <176471@nixpkgs.nixlore.dev>
References: <176471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176471/commits/50687b9a9e1ba337f110d6d07bd5bedb4facde31
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

npm now fails if $HOME is not set, see #176127
---
 pkgs/data/fonts/iosevka/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 04e5b48bd0bd..c145aad8d7d7 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
+    export HOME=$TMPDIR
     runHook preBuild
     npm run build --no-update-notifier -- --jCmd=$NIX_BUILD_CORES ttf::$pname >/dev/null
     runHook postBuild
