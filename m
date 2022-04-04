From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: Drop unnecessary backslash-escape
Date: Mon, 04 Apr 2022 02:42:20 +0000
Message-ID: <167116.patch.decd4a47da37@nixpkgs.nixlore.dev>
In-Reply-To: <167116@nixpkgs.nixlore.dev>
References: <167116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167116/commits/decd4a47da3763f32cab3c3473fd5bc1497766fd
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no backslash interpretation going on within single-quote strings
which means there's no need to escape the backslash. Since this was going
on within single-quote strings the $exclude variable ended up having 2
backslashes (`\\`) instead of the intended single backslash. This meant
that the regex that was built up was incorrect. For example prometheus'
exclude contents before and after this change are:

✕: \(/_\|examples\|Godeps\|testdata\\|documentation/prometheus-mixin\)
✓: \(/_\|examples\|Godeps\|testdata\|documentation/prometheus-mixin\)
---
 pkgs/development/go-modules/generic/default.nix  | 2 +-
 pkgs/development/go-packages/generic/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index f986d164ee8c..e2428edbb268 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -176,7 +176,7 @@ let
         IFS=' ' read -r -a excludedArr <<<$excludedPackages
         printf -v excludedAlternates '%s\\|' "''${excludedArr[@]}"
         excludedAlternates=''${excludedAlternates%\\|} # drop final \| added by printf
-        exclude+='\\|'"$excludedAlternates"
+        exclude+='\|'"$excludedAlternates"
       fi
       exclude+='\)'
 
diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 6e96f443ff9f..3d633324eefe 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -155,7 +155,7 @@ let
         IFS=' ' read -r -a excludedArr <<<$excludedPackages
         printf -v excludedAlternates '%s\\|' "''${excludedArr[@]}"
         excludedAlternates=''${excludedAlternates%\\|} # drop final \| added by printf
-        exclude+='\\|'"$excludedAlternates"
+        exclude+='\|'"$excludedAlternates"
       fi
       exclude+='\)'
 
