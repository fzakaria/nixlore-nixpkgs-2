From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 12 Apr 2023 12:36:42 +0000
Message-ID: <194475.rc1164072610@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1163825309@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1163825309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1164072610
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -14,14 +13,14 @@ let
> [...]
>    pname = "difftastic";
>    version = "0.46.0";
>  
>    src = fetchFromGitHub {
>      owner = "wilfred";
> -    repo = pname;
> -    rev = version;
> +    repo = finalAttrs.pname;

It's worse: it wouldn't even break for you but for someone else, because - having the output - you don't need to re-run the FOD.

D.R.Y: do repeat yourself ;)
