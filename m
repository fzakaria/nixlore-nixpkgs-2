From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gather.nix: filter out aliases
Date: Wed, 15 Feb 2023 15:21:56 +0000
Message-ID: <216488.patch.4b94288cb671@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488/commits/4b94288cb671eacfe9f529a164f02ec37f2b142d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also filters out other packages with hydraPlatforms == [ ] like
emscriptenPackages.zlib which is nice for us.
---
 pkgs/top-level/pkg-config/default-providers.json | 10 ----------
 pkgs/top-level/pkg-config/gather.nix             |  6 +++++-
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/pkg-config/default-providers.json b/pkgs/top-level/pkg-config/default-providers.json
index f54bde709321..1e2ec4d4c4a6 100644
--- a/pkgs/top-level/pkg-config/default-providers.json
+++ b/pkgs/top-level/pkg-config/default-providers.json
@@ -266,11 +266,6 @@
       "liblapack"
     ]
   },
-  "libR": {
-    "attrPath": [
-      "R"
-    ]
-  },
   "libavutil": {
     "attrPath": [
       "ffmpeg"
@@ -778,10 +773,5 @@
     "attrPath": [
       "libyaml"
     ]
-  },
-  "zlib": {
-    "attrPath": [
-      "zlib"
-    ]
   }
 }
diff --git a/pkgs/top-level/pkg-config/gather.nix b/pkgs/top-level/pkg-config/gather.nix
index a7995564243f..a03de1893d5e 100644
--- a/pkgs/top-level/pkg-config/gather.nix
+++ b/pkgs/top-level/pkg-config/gather.nix
@@ -46,7 +46,11 @@ let
           inherit (builtins.tryEval x) value success;
         in
           if !success then [ ]
-          else if lib.isDerivation value && value ? meta.pkgConfigModules then
+          else if lib.isDerivation value
+                  # All alias infrastructure should call dontDistribute on the
+                  # aliased packages which should allow us to detect them.
+                  && !(value.meta.hydraPlatforms or null == [ ])
+                  && value ? meta.pkgConfigModules then
             builtins.map
               (pkgConfigModule: { ${pkgConfigModule} = { inherit attrPath; }; })
               value.meta.pkgConfigModules
