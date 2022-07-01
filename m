From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 21:55:08 +0000
Message-ID: <179808.rc912266676@nixpkgs.nixlore.dev>
In-Reply-To: <179808.rc912265252@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.rc912265252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912266676
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -62,10 +62,25 @@ let
> [...]
> +  openasar = callPackage ./openasar.nix { unzip = unzipFix; };
>  
>    packages = (builtins.mapAttrs
> -    (_: value: callPackage package (value // { inherit src version openasar; meta = meta // { mainProgram = value.binaryName; }; }))
> +    (_: value: callPackage package
> +      (value // {
> +        inherit src version openasar withOpenASAR;
> +        unzip = unzipFix;

Done.

I also moved `unzipFix` to the insides of `openasar.nix`.

Now a new question, is it better to constrain it to `postPatch`'s scope or can I leave it in the derivation's `let..in`?
