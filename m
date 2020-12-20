From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Sun, 20 Dec 2020 23:37:47 +0000
Message-ID: <107214.rc546453148@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r546453148
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -79,13 +77,18 @@ rec {
> [...]
> -        else if final.isx86_32 then "x86"
> -        else if final.isx86_64 then "x86"
> -        else if final.isMips then "mips"
> -        else final.parsed.cpu.name;
> +      # Just a guess, based on `system`
> +      inherit
> +        (platforms.blank // {
> +          linux-kernel.arch =

See https://github.com/NixOS/nixpkgs/pull/107214/files#r546453094
