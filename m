From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mandoc: 1.14.5 -> 1.14.6
Date: Thu, 23 Sep 2021 19:47:30 +0000
Message-ID: <138560.rc715103105@nixpkgs.nixlore.dev>
In-Reply-To: <138560.r762423186@nixpkgs.nixlore.dev>
References: <138560@nixpkgs.nixlore.dev> <138560.r762423186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138560#discussion_r715103105
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -0,0 +1,98 @@
> [...]
> +          documentation.mandoc is a replacement for documentation.man,
> +          so they can't both be enabled at the same time.
> +        '';
> +      }
> +    ];
> +
> +    environment = {
> +      systemPackages = [ pkgs.mandoc ];

I'd like to see this become a `package` option, especially since `pkgs.mandoc` is referred to in a very hard to override way elsewhere in the module expression (`makewhatis = "${lib.getBin pkgs.mandoc}/bin/makewhatis";`).

`documentation.man.man-db.package` should probably become a thing too.
