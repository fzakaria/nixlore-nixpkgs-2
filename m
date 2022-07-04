From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Bracket the nested type descriptions for easier reading
Date: Mon, 04 Jul 2022 08:32:52 +0000
Message-ID: <180007.rc912758803@nixpkgs.nixlore.dev>
In-Reply-To: <180007.rc912526701@nixpkgs.nixlore.dev>
References: <180007@nixpkgs.nixlore.dev> <180007.rc912526701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180007#discussion_r912758803
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -397,7 +397,7 @@ rec {
>  
>      listOf = elemType: mkOptionType rec {
>        name = "listOf";
> -      description = "list of ${elemType.description}";
> +      description = "list of (${elemType.description})";

See comment, improving this logic would be nice but needs the types themselves to tell whether they want to be bracketed, I didn’t want to make that nontrivial change.
