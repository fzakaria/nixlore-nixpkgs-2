From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailhog: fix --version output
Date: Thu, 04 Mar 2021 11:55:34 +0000
Message-ID: <115061.rc587408453@nixpkgs.nixlore.dev>
In-Reply-To: <115061.patch.10bebca08814@nixpkgs.nixlore.dev>
References: <115061@nixpkgs.nixlore.dev> <115061.patch.10bebca08814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115061#discussion_r587408453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailhog/default.nix b/pkgs/servers/mail/mailhog/default.nix
> @@ -13,6 +13,12 @@ buildGoPackage rec {
>      sha256 = "124216850572r1h0ii7ad6jd1cd5czcvkz7k2jzvjb4pv2kl8p3y";
>    };
>  
> +  # set the version. see: MailHog's Makefile
> +  buildFlagsArray = ''
> +    -ldflags=
> +    -X main.version=${version}

```suggestion
    -ldflags=-s -w -X main.version=${version}
```
