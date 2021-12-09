From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Warn about options without type
Date: Thu, 09 Dec 2021 20:16:18 +0000
Message-ID: <127066.c990212412@nixpkgs.nixlore.dev>
In-Reply-To: <127066@nixpkgs.nixlore.dev>
References: <127066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127066#issuecomment-990212412
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point was that not setting a `description` doesn't give any warnings for user-defined options, in contrast to an unset `type`.

I think if we just throw warnings for undeclared types in nixpkgs (or rather, for all modules that are rendered into the manual, which can include user modules if `documentation.nixos.includeAllModules` is enabled) should be good enough, which is also what happens for `description`. I don't think we should give warnings for other options, especially as we will have a better default type eventually with `types.anything`.

For the suggestion of only giving a warning for rendered options, here's a patch that makes it work, notably assuming that `types.unspecified` is an unspecified type, which honestly sounds like it's original intention:
```diff
diff --git a/lib/options.nix b/lib/options.nix
index 5d52f065af0..c7970d38e73 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -185,7 +185,13 @@ rec {
             then true
             else opt.visible or true;
           readOnly = opt.readOnly or false;
-          type = opt.type.description or null;
+          type =
+            if opt.type.name == "unspecified"
+            then lib.warn
+              ("Option `${showOption loc}' defined in ${showFiles opt.declarations} has no type.\n"
+              +"       Please specify a valid types from <nixpkgs/lib/types.nix> or use types.raw if there is no appropriate type.")
+              null
+            else opt.type.description or null;
         }
         // optionalAttrs (opt ? example) { example = scrubOptionValue opt.example; }
         // optionalAttrs (opt ? default) { default = scrubOptionValue opt.default; }
```
This notably does mention `types.raw` from https://github.com/NixOS/nixpkgs/pull/132448 as the type to use when no other type is appropriate, because `types.unspecified` wouldn't work of course. We could also mention `types.anything` here as an alternative. Differences are:
- `types.raw` doesn't recurse into the structure at all, also meaning it doesn't do any merging and only one definition is allowed. This should be used for things like package sets, e.g. `services.xserver.windowManager.xmonad.haskellPackages`
- `types.anything` fully recurses into the structure with a safe default merge function that doesn't discard anything, it supports nested `mkIf`'s and co. which get properly handled.
