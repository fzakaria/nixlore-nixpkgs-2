From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Fri, 02 Sep 2022 11:49:36 +0000
Message-ID: <169797.rc961592410@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961057310@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961057310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961592410
X-GitHub-Login: erictapen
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

Done.
