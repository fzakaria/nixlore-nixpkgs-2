From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Thu, 13 Oct 2022 06:36:34 +0000
Message-ID: <194207.rc994214989@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc991152912@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc991152912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r994214989
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -16,6 +16,18 @@ let
> [...]
> +      (foldl'
> +        (final: override: pkgs:
> +          let
> +            final' = final pkgs;
> +          in final' // (override.value (pkgs // final')))
> +        (const {}));
> +  };
> +

@roberth @infinisil  I'm happy to implement a better version of that type in the future, but no guarantees that I'll get to it soon :)
