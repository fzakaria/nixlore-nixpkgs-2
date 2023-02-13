From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 13 Feb 2023 10:15:11 +0000
Message-ID: <197547.rc1104249669@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1102001242@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1102001242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1104249669
X-GitHub-Login: roberth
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

The time has come to deprecate the functions we consider to be probably internal. By deprecating them, we can figure out whether anyone uses them, while hopefully relieving us of this supposedly needless contract soon-ish.
