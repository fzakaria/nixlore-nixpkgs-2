From: "pl-semiotics" <pl-semiotics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 04 Nov 2020 07:23:51 +0000
Message-ID: <102503.rc517139372@nixpkgs.nixlore.dev>
In-Reply-To: <102503.rc516140862@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev> <102503.rc516140862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r517139372
X-GitHub-Login: pl-semiotics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -402,7 +402,7 @@ rec {
>        else if hasPrefix "genode" (elemAt l 2)
>          then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = elemAt l 2; }
>        else throw "Target specification with 3 components is ambiguous";
> -    "4" =    { cpu = elemAt l 0; vendor = elemAt l 1; kernel = elemAt l 2; abi = elemAt l 3; };
> +    "4" =    { cpu = elemAt l 0; vendor = if elemAt l 1 == "oe" then "unknown" else elemAt l 1; kernel = elemAt l 2; abi = elemAt l 3; };

If we do want to use the binary toolchain, we have to deal with the fact that its target specifications are different from Nixpkgs's.  I couldn't find any way to do this without either hackery in parse.nix or overriding the parsed representation of the config itself, which is the main reason why I didn't try to upstream the configuration in the first place.
