From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/arion: init
Date: Fri, 29 Oct 2021 16:26:54 +0000
Message-ID: <143451.rc739380022@nixpkgs.nixlore.dev>
In-Reply-To: <143451.rc739370284@nixpkgs.nixlore.dev>
References: <143451@nixpkgs.nixlore.dev> <143451.rc739370284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143451#discussion_r739380022
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -180,7 +180,10 @@ rec {
>            description = opt.description or (lib.warn "Option `${name}' has no description." "This option has no description.");
>            declarations = filter (x: x != unknownModule) opt.declarations;
>            internal = opt.internal or false;
> -          visible = opt.visible or true;
> +          visible =
> +            if (opt?visible && opt.visible == "shallow")

1.2.0 (current nixpkgs) leaves it as is.

I prefer `a?b` because it is closer to `a.b` than `a * b`, as the right hand side is not an expression but a field name.
