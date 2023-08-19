From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] honk: 0.9.91 -> 1.0.0
Date: Sat, 19 Aug 2023 10:26:02 +0000
Message-ID: <250132.rc1299168513@nixpkgs.nixlore.dev>
In-Reply-To: <250132.rc1299159112@nixpkgs.nixlore.dev>
References: <250132@nixpkgs.nixlore.dev> <250132.rc1299159112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250132#discussion_r1299168513
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
> @@ -1,21 +1,32 @@
> [...]
> +  ];
> +
>    subPackages = [ "." ];
>  
>    postPatch = ''
> -    substituteInPlace honk.go --replace \
> +    substituteInPlace main.go --replace \
>        "var viewDir = \".\"" \

> That's actually possible to add the `-viewdir` parameter to honk. This is just to have something working out of the box without adding any extra argument.

I see. I saw your [honk module PR](https://github.com/NixOS/nixpkgs/pull/249765) and I won't be able to review it. But I think it's OK to keep this substitution as is, but perhaps it'd be ideal to maybe remove it in favor of the module taking care of it. I am just thinking out loud, no action is strictly requested :).
