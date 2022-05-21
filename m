From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sat, 21 May 2022 18:47:07 +0000
Message-ID: <173799.rc878748359@nixpkgs.nixlore.dev>
In-Reply-To: <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878748359
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,134 @@
> [...]
> +        STASH_PORT = toString cfg.port;
> +        STASH_EXTERNAL_HOST = toString cfg.externalHost;
> +      };
> +
> +      path = stashPackages;
> +
> +      preStart = ''
> +        mkdir -p ~/.stash && chmod 777 ~/.stash;

```suggestion
        mkdir -p ~/.stash && chmod 0700 ~/.stash;
```

Is 777 really necessary?
