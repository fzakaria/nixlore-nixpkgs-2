From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 09 Feb 2023 20:43:45 +0000
Message-ID: <197547.rc1102001242@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1102001242
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -342,28 +347,52 @@ rec {
> [...]
>  
> -  # collectModules :: (modulesPath: String) -> (modules: [ Module ]) -> (args: Attrs) -> [ Module ]
> +  # collectModules :: (class: String) -> (modulesPath: String) -> (modules: [ Module ]) -> (args: Attrs) -> [ Module ]
>    #
>    # Collects all modules recursively through `import` statements, filtering out
>    # all modules in disabledModules.
> -  collectModules = let
> +  collectModules = class: let

This is technically a breaking change since `collectModule` is exposed under `lib.modules.collectModule`, but that's arguably a design mistake, it should never have been exposed, I'd be in favor of making it or marking it internal somehow.
