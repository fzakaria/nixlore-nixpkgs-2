From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: change config type
Date: Wed, 13 Oct 2021 19:37:18 +0000
Message-ID: <141555.rc728388797@nixpkgs.nixlore.dev>
In-Reply-To: <141555.rc728382816@nixpkgs.nixlore.dev>
References: <141555@nixpkgs.nixlore.dev> <141555.rc728382816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141555#discussion_r728388797
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -20,7 +20,7 @@ in
>        };
>  
>        config = mkOption {
> -        type = types.attrs;
> +        type = with types; attrsOf anything;

this type allows list of lists like `{ a.b = [[1]]; }`, also more primitives are supported
