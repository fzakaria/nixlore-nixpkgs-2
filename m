From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 02:27:57 +0000
Message-ID: <121870.rc627035028@nixpkgs.nixlore.dev>
In-Reply-To: <121870.r652910174@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev> <121870.r652910174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#discussion_r627035028
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -66,7 +66,7 @@ in rec {
>    # These are the extra arguments passed to every module.  In
>    # particular, Nixpkgs is passed through the "pkgs" argument.
>    extraArgs = extraArgs_ // {
> -    inherit baseModules extraModules modules;
> +    inherit specialArgs baseModules extraModules modules;

Doing it like this won't include the defaulted `modulesPath` in the `specialArgs` argument. Instead I suggest doing this in the `evalModules` definition instead:
```diff
diff --git a/lib/modules.nix b/lib/modules.nix
index 6b3faa447be..3ad1da4dd44 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -128,7 +128,7 @@ rec {
         let collected = collectModules
           (specialArgs.modulesPath or "")
           (modules ++ [ internalModule ])
-          ({ inherit lib options config; } // specialArgs);
+          ({ inherit lib options config specialArgs; } // specialArgs);
         in mergeModules prefix (reverseList collected);
 
       options = merged.matchedOptions;
```

This also has the advantage that no modules need to be evaluated to access `specialArgs` this way, which works the same for individual specialArgs values.
