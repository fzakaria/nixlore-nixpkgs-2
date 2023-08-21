From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "buildGoModule: set GOPROXY to go default"
Date: Mon, 21 Aug 2023 06:12:22 +0000
Message-ID: <250492.patch.fbfdd605a041@nixpkgs.nixlore.dev>
In-Reply-To: <250492@nixpkgs.nixlore.dev>
References: <250492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250492/commits/fbfdd605a041ac09069c1e49433cfdc1e97ee57b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3392d56b728983d5437cf50b0872515c24b87a05.

Fixed in cbc976a97c3372e1eec5db021db994b85e098d12
---
 pkgs/build-support/go/module.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 586af56bd98f..09b43063fb96 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -87,9 +87,6 @@ let
       runHook preConfigure
       export GOCACHE=$TMPDIR/go-cache
       export GOPATH="$TMPDIR/go"
-      # fixes 'GOPROXY list is not the empty string, but contains no entries'
-      # "https://proxy.golang.org,direct" is the go default
-      export GOPROXY="''${GOPROXY:-"https://proxy.golang.org,direct"}" # respect impureEnvVars
       cd "${modRoot}"
       runHook postConfigure
     '';
