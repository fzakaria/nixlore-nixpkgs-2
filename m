From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Tue, 27 Jul 2021 16:59:52 +0000
Message-ID: <131255.rc677637275@nixpkgs.nixlore.dev>
In-Reply-To: <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r677637275
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -0,0 +1,324 @@
> [...]
> +            pool size goes above this, they are closed when released, do not
> +            worry about this unless you receive tons of requests per second.
> +          '';
> +        };
> +      };
> +
> +      config = {
> +        hmacKey = mkOption {

is it necessary to make this key configurable, given that if it is configured, then it will end up world readable in the store? If the user really wants to configure it, they can use the rfc42-style `settings` option.
