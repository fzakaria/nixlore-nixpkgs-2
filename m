From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Sat, 25 Sep 2021 02:02:58 +0000
Message-ID: <139174.rc715974600@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc715952560@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc715952560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r715974600
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +      rate_limit.post_per_second = mkDefault 600;
> +      rate_limit.register = mkDefault 3;
> +      rate_limit.register_per_second = mkDefault 3600;
> +      rate_limit.image = mkDefault 6;
> +      rate_limit.image_per_second = mkDefault 3600;
> +    };
> +
> +    # TODO: Check if this can't be put under /var/lib

I think here the problem was not so much to say where it is, but more how to get it there.
Now that I think about it with a fresh mind, we should probably use ExecPreStart to copy the configuration over to the right location.
