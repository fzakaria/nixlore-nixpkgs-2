From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improved submodule `name` passing
Date: Sat, 10 Oct 2020 08:27:04 +0000
Message-ID: <97378.rc502764073@nixpkgs.nixlore.dev>
In-Reply-To: <97378.patch.47106ef129be@nixpkgs.nixlore.dev>
References: <97378@nixpkgs.nixlore.dev> <97378.patch.47106ef129be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378#discussion_r502764073
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -438,10 +447,32 @@ rec {
> [...]
>              modules = allModules defs;
>              inherit specialArgs;
> -            args.name = last loc;
> +            args = {
> +              inherit nameStack;
> +            } // optionalAttrs (nameStack != []) {
> +              # For backwards compatibility, expose the most relevant name
> +              # directly

```suggestion
              # Conveniently expose the most relevant name directly
```

This is the most used one, so let's keep it around.
