From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Thu, 30 Dec 2021 12:19:46 +0000
Message-ID: <152160.rc776702498@nixpkgs.nixlore.dev>
In-Reply-To: <152160.rc776562148@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.rc776562148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r776702498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -r $src/api $out/lib/funkwhale
> +
> +    chmod +w $out/lib/funkwhale
> +    cp -r ${frontend}/ $out/lib/funkwhale/front

Looks like IFD to me.

```
error: cannot read '/build/store/qj51dlf6gibab5hm4a6h22sgicsq42zf-source/front/package.json', since path '/build/store/3khl9w0x8hx0v034p7ypsj82ygv66761-source.drv' is not valid

       at /nix/store/pyzjdbyr1shws1hhy28h94gs4drimlc3-source/lib/trivial.nix:282:24:

          281|   importJSON = path:
          282|     builtins.fromJSON (builtins.readFile path);
             |                        ^
          283|

       … while evaluating 'importJSON'
```
