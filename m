From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 20:06:38 +0000
Message-ID: <169797.rc961057310@nixpkgs.nixlore.dev>
In-Reply-To: <169797.patch.26aa22f2f90a@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.patch.26aa22f2f90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961057310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +  pyproject = ./pyproject.toml;
> +  poetrylock = ./poetry.lock;
> +  # The default timeout for the celery check is much too short upstream, so
> +  # we increase it. I guess this is due to the fact that we test the setup
> +  # very early into the initialization of the server, so the load might be
> +  # higher compared to production setups?
> +  patches = [ ./longer-celery-wait-time.patch ];

Leave space for other patches.

```suggestion
  patches = [
    # The default timeout for the celery check is much too short upstream, so
    # we increase it. I guess this is due to the fact that we test the setup
    # very early into the initialization of the server, so the load might be
    # higher compared to production setups?
    ./longer-celery-wait-time.patch
  ];
```
