From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Mon, 18 Jan 2021 14:45:29 +0000
Message-ID: <108848.rc559615238@nixpkgs.nixlore.dev>
In-Reply-To: <108848.patch.f7be0e2a80e0@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev> <108848.patch.f7be0e2a80e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#discussion_r559615238
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -19,6 +20,14 @@ let
> [...]
> +          cache = if (cache == "redis") then {
> +            redis.enable = true;
> +          } else if (cache == "memcache") then {
> +            memcached.enable = true;
> +          } else if (cache == "memory") then {
> +            memory.enable = true;
> +          } else {
> +          };

```suggestion
          cache = { ${cache}.enable = true; };
```

This actually works.  If `cache` is `null` this will evaluate to an empty attribute set:
```
nix-repl> cache = null

nix-repl> { ${cache}.enable = true; }
{ }
```
