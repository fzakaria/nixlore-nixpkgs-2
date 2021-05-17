From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Mon, 17 May 2021 21:20:12 +0000
Message-ID: <123046.rc633876572@nixpkgs.nixlore.dev>
In-Reply-To: <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r633876572
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,251 @@
> [...]
> +    # Needs to connect to redis
> +    # PrivateNetwork = true;
> +    PrivateTmp = true;
> +    PrivateUsers = true;
> +    ProcSubset = "pid";
> +    ProtectClock = true;
> +    # Breaks if the home dir of the user is in /home
> +    # ProtectHome = true;

```suggestion
    ProtectHome = true;
    ReadWritePaths = [
      cfg.consumptionDir
      cfg.dataDir
      cfg.mediaDir
    ];
```

You just have to explicitly allow access if you enable ProtectHome IIRC.
