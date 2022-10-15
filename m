From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] ihaskell: test on Hydra, as mistune is no longer marked insecure
Date: Sat, 15 Oct 2022 17:31:30 +0000
Message-ID: <196169.patch.3fb516a5d988@nixpkgs.nixlore.dev>
In-Reply-To: <196169@nixpkgs.nixlore.dev>
References: <196169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196169/commits/3fb516a5d9888b80c068a9adbd106588ca33b329
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/ihaskell/wrapper.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/tools/haskell/ihaskell/wrapper.nix b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
index 82fca2db5df4..b5ea07dde147 100644
--- a/pkgs/development/tools/haskell/ihaskell/wrapper.nix
+++ b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
@@ -26,9 +26,4 @@ buildEnv {
       fi
     done
   '';
-  meta = {
-    # ihaskell has an indirect dependency on the Python package mistune, which
-    # is marked insecure.
-    hydraPlatforms = lib.platforms.none;
-  };
 }
