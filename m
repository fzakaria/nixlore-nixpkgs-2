From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] texlive.combined.scheme-infraonly: enable building on Hydra
Date: Sat, 10 Oct 2020 03:19:52 +0000
Message-ID: <100121.patch.1e87de13a53b@nixpkgs.nixlore.dev>
In-Reply-To: <100121@nixpkgs.nixlore.dev>
References: <100121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100121/commits/1e87de13a53b5fda2b92b5ffa6cbeb796bff508f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This used to be broken, but recently was fixed.
---
 pkgs/tools/typesetting/tex/texlive/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index cc6763e9ee91..3d9283e70a32 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -192,8 +192,6 @@ in
           addMetaAttrs rec {
             description = "TeX Live environment for ${pname}";
             platforms = lib.platforms.all;
-            hydraPlatforms = lib.optionals
-              (!lib.elem pname ["scheme-infraonly"]) platforms;
             maintainers = with lib.maintainers;  [ veprbl ];
           }
           (combine {
