From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Wed, 20 Dec 2023 14:27:31 +0000
Message-ID: <251687.rc1432784818@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1432784818
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +        # Find out why Cryptpad has this in their documetation. Does this decrease the security of a Cryptpad install
> +        # if not used?
> +        # diffie-hellman parameters are used to negotiate keys for your session
> +        # generate strong parameters using the following command
> +        # ssl_dhparam /etc/nginx/dhparam.pem; # openssl dhparam -out /etc/nginx/dhparam.pem 4096
> +        #
> +        # sslDhparam = null;
> +

```suggestion
```

I've looked into this. [According to the Nginx doc](https://nginx.org/en/docs/http/ngx_http_ssl_module.html#ssl_dhparam) DHE ciphers are disabled if ssl_dhparam is not set in Nginx versions after 1.11.0 (nixpkgs 23.11 currently uses Nginx 1.24.0).
Not having DHE ciphers enabled may cause some issues with older browsers, but I don't think that's something we need to worry about here so I suggest we safely remove this FIXME block.
Reference: https://security.stackexchange.com/questions/263040/tlsv1-should-dhe-be-enabled
