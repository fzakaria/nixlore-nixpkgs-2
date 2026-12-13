From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octave: write every element of requiredOctavePackages
Date: Sun, 13 Dec 2026 22:17:55 +0000
Message-ID: <602077.patch.1dbd9c4a8720@nixpkgs.nixlore.dev>
In-Reply-To: <602077@nixpkgs.nixlore.dev>
References: <602077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602077/commits/1dbd9c4a8720678a1d479e7bbb11805e78a97c29
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../octave/hooks/write-required-octave-packages-hook.sh         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/octave/hooks/write-required-octave-packages-hook.sh b/pkgs/development/interpreters/octave/hooks/write-required-octave-packages-hook.sh
index 6c5de6e4fc4f..bd2920621f2f 100644
--- a/pkgs/development/interpreters/octave/hooks/write-required-octave-packages-hook.sh
+++ b/pkgs/development/interpreters/octave/hooks/write-required-octave-packages-hook.sh
@@ -7,7 +7,7 @@ writeRequiredOctavePackagesPhase() {
     echo "Executing writeRequiredOctavePackagesPhase"
 
     mkdir -p $out/nix-support
-    echo ${requiredOctavePackages} > $out/nix-support/required-octave-packages
+    echo ${requiredOctavePackages[*]} > $out/nix-support/required-octave-packages
 }
 
 # Yes its a bit long...
