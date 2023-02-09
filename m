From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 09 Feb 2023 20:44:40 +0000
Message-ID: <197547.rc1102002184@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1102002184
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -105,6 +105,10 @@ rec {
>                    # when resolving module structure (like in imports). For everything else,
>                    # there's _module.args. If specialArgs.modulesPath is defined it will be
>                    # used as the base path for disabledModules.
> +                  #
> +                  # `specialArgs.class`:
> +                  # A nominal type for modules. When set and non-null, this adds a check to
> +                  # make sure that only compatible modules are imported.
>                    specialArgs ? {}

While I generally like the module class concept, I think it should be thought about a bit more. Here's some questions:
1. What about submodules? Should they be able to use classes too? If yes, what should the classes be called?
2. If we have lots of classes, would we have conflicts? Would we need a convention to avoid them or resolve them? Especially in light of third-party code interacting with each other, not just within Nixpkgs
3. What do these classes exactly do? Can we formally write down the semantics? Currently they don't have any changed behavior other than throw an error in some cases so this might not be that hard.
4. Related: Would we want versioning for this, now or in the future? This is made for third-parties where the Nixpkgs version that gets used can vary greatly, would we need to attach a NixOS release number to the class? Would we need a way for third-parties to provide different modules depending on the NixOS release and the class itself?  
5. Could there be false positives, where users _want_ to have a module shared between two differing classes? I guess this is probably fine since modules can always omit class for the check not to happen

Maybe I'm overly-anxious here, just trying to think of the possibilities
