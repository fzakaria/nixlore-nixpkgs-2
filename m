From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't require ellipsis in NixOS module definitions.
Date: Thu, 28 Mar 2024 15:13:56 +0000
Message-ID: <254212.rc1543151022@nixpkgs.nixlore.dev>
In-Reply-To: <254212.patch.0af259181e35@nixpkgs.nixlore.dev>
References: <254212@nixpkgs.nixlore.dev> <254212.patch.0af259181e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254212#discussion_r1543151022
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -510,7 +511,7 @@ let
>        # context on the explicit arguments of "args" too. This update
>        # operator is used to make the "args@{ ... }: with args.lib;" notation
>        # works.
> -    in f (args // extraArgs);
> +    in f (builtins.intersectAttrs (functionArgs f) (args // extraArgs));

Looks like performance can improve slightly with this change:

```suggestion
    in f extraArgs;
```

(and a rename would be in order)
