From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 06 Jul 2023 22:44:23 +0000
Message-ID: <241973.rc1254994436@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1254958307@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1254958307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1254994436
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -719,66 +814,128 @@ in {
> [...]
> +              }
> +            ];
> +          };
> +      in
> +      lib.mkMerge ([
> +        {
> +          matrix-synapse = lib.mkMerge [
> +            baseServiceConfig

I'm not sure whether that'd be faster but personally I feel like the current way looks a lot cleaner. With only one `mkMerge` it would look something like this:

```nix
mkMerge ([
  { matrix-synapse = baseServiceConfig; }
  {
    matrix-synapse = {
      ...
    };
  }
]
++ (builtins.map ...));
```
