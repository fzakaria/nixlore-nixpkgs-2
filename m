From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add lfs option to allow enabling and installing lfs easily
Date: Mon, 11 Oct 2021 16:38:22 +0000
Message-ID: <141255.rc726324478@nixpkgs.nixlore.dev>
In-Reply-To: <141255.rc726288535@nixpkgs.nixlore.dev>
References: <141255@nixpkgs.nixlore.dev> <141255.rc726288535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141255#discussion_r726324478
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -31,15 +31,39 @@ in
> [...]
> +          clean = "git-lfs clean -- %f";
> +          smudge = "git-lfs smudge -- %f";
> +          process = "git-lfs filter-process";
> +          required = true;
> +        };
> +      };
> +    })
> +  ];

this doesn't work when the user has 2 config files that both use filter, it only fixes this very specific use case and also is way too much of a hack imo

I did something else, the alternative would be the long attrsOf chain but I'd rather avoid that
