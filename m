From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 22:51:56 +0000
Message-ID: <121870.rc627814232@nixpkgs.nixlore.dev>
In-Reply-To: <121870.rc627035028@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev> <121870.rc627035028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#discussion_r627814232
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

If you want to access `specialArgs` you could expose it from `eval-config.nix` instead
