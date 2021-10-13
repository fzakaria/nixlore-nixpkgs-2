From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: change config type
Date: Wed, 13 Oct 2021 19:27:48 +0000
Message-ID: <141555.rc728382816@nixpkgs.nixlore.dev>
In-Reply-To: <141555.patch.471cfaf523df@nixpkgs.nixlore.dev>
References: <141555@nixpkgs.nixlore.dev> <141555.patch.471cfaf523df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141555#discussion_r728382816
X-GitHub-Login: mkg20001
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

```nix
type = with types; let 
  t = [ str int bool ];
  t2 = [ listOf (oneOf t) ] ++ t;
  t3 = attrsOf (oneOf t2 ++ t);
  t4 = attrsOf (oneOf t2 ++ [ t3 ]);
in
  t4
```

something like this could be used (not tested). allows attrsets 2 levels deep. allows lists and primitive types as values.
