From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Wed, 20 Dec 2023 14:29:56 +0000
Message-ID: <251687.rc1432787707@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1432787707
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +        # FIXME: Check / compare this with [Nginx module configuration in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/web-servers/nginx/default.nix).
> +        # Find out why Cryptpad has this in their documentation. Does this decrease the security of a Cryptpad install
> +        # if not used?
> +        # replace with the IP address of your resolver
> +        # resolver 8.8.8.8 8.8.4.4 1.1.1.1 1.0.0.1 9.9.9.9 149.112.112.112 208.67.222.222 208.67.220.220;
> +        #
> +        # resolver = {};
> +

```suggestion
```
I've looked into this. Nginx allows you to specify built in resolver configuration, but I assume it falls back to the system resolver. Either way users can configure this through the [Nginx NixOS module settings](https://search.nixos.org/options?channel=23.11&show=services.nginx.resolver&from=0&size=50&sort=relevance&type=packages&query=nginx+resolver) so I think it's safe to remove this here.
