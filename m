From: "Kai Harries" <kai.harries@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] [20.09] git-mediate: enable Hydra build again
Date: Sat, 14 Nov 2020 09:45:30 +0000
Message-ID: <103788.patch.86a6c86f1638@nixpkgs.nixlore.dev>
In-Reply-To: <103788@nixpkgs.nixlore.dev>
References: <103788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103788/commits/86a6c86f16382084f2c5d3f490e1e454af0a69e0
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-mediate was unbroke in e5aef9821bf5ab8efa736f526a66de6396cdf25c
but I forgot to enable the Hydra build again by removing the
hydraPlatforms line.  Fixing my faux pas with this commit.

Additional I am removing the setting of broke to false, since false
seems to be anyhow the default.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a8d75fd7c800..f864b54ca027 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -102192,8 +102192,6 @@ self: {
        ];
        description = "Tool to help resolving git conflicts";
        license = stdenv.lib.licenses.gpl2;
-       hydraPlatforms = stdenv.lib.platforms.none;
-       broken = false;
      }) {};
 
   "git-monitor" = callPackage
