From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Mon, 02 Nov 2020 17:30:27 +0000
Message-ID: <102503.rc516140862@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r516140862
X-GitHub-Login: siraben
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

Yes, it's a hack. I'd like to know how this can be done differently.
