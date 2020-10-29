From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: z80: add cross-compile support
Date: Thu, 29 Oct 2020 16:41:27 +0000
Message-ID: <101993.rc514406212@nixpkgs.nixlore.dev>
In-Reply-To: <101993.patch.e07dbedcfaf2@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev> <101993.patch.e07dbedcfaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993#discussion_r514406212
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -68,7 +68,7 @@ in lib.init bootStages ++ [
>             else if crossSystem.useLLVM or false
>               then buildPackages.llvmPackages_8.lldClang
>             else if crossSystem.isZ80
> -             then buildPackages.z88dk
> +             then buildPackages.z88dk-unwrapped

This should be `buildPackages.z88dk` so I guess we'll need to figure out a different way to break the cycle.
