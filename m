From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-language-server: 2.4.1 -> 2.5.0
Date: Wed, 05 Oct 2022 14:40:41 +0000
Message-ID: <194221.c1268534551@nixpkgs.nixlore.dev>
In-Reply-To: <194221@nixpkgs.nixlore.dev>
References: <194221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194221#issuecomment-1268534551
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> failure of both elm-pages and elm-doc-preview is a regression. This needs to be fixed before merge of this PR.

So the `bufferutil` dependency (that is causing both errors and pulled in by `ws`) I think popped up in this PR because dev/peer dependencies finally got fixed in node2nix, but apparently the install script for `bufferutil` seems to not find `node-gyp-build`. This is probably a bug in node2nix and the `nodePackages` package set handles this by overrides to manually inject it into PATH (and node2nix seems to be on life-support at this point pending a new approach with `buildNpmPackage` that is hopefully merged soon)

You can probably just use the below patch to override `elm-doc-preview` and fix/bandaid this issue, if you think that's the best/easiest way forward @afreakk @turboMaCk

elm-doc-preview-override.patch
```diff
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 132811eb3f2..b00a9507b53 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -238,8 +238,12 @@ in lib.makeScope pkgs.newScope (self: with self; {
         }
       );
 
+      elm-doc-preview = nodePkgs."elm-doc-preview".overrideAttrs (old: {
+        nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ old.nodejs.pkgs.node-gyp-build ];
+      });
+
       lamdera = callPackage ./packages/lamdera.nix {};
 
-      inherit (nodePkgs) elm-doc-preview elm-live elm-upgrade elm-xref elm-analyse elm-git-install;
+      inherit (nodePkgs) elm-live elm-upgrade elm-xref elm-analyse elm-git-install;
     })
   )
```
