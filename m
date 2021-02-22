From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 22 Feb 2021 18:00:57 +0000
Message-ID: <113994.rc580464545@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc580438198@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc580438198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r580464545
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  patches = [
> +    # default-logger.patch switches default logger to /dev/stdout. Otherwise calibre-web tries to open a file relative
> +    # to its location, which can't be done as the store is read-only. Log file location can later be configured using UI
> +    # if needed.
> +    ./default-logger.patch
> +    # DB migrations adds an '-m' CLI option that instructs calibre-web to run DB migrations and exit. This is gonna be
> +    # used to configure calibre-web declaratively, as most of its configuration parameters are stored in the DB.
> +    ./db-migrations.patch

> I don't think packaging should add new options.

I agree. I was rather reluctant to add it. But the only way to configure `calibre-web` is through the sqlite DB. So if we want to have a declarative module, and I'd like to have one, we need to have a way to ensure that DB exists even before the first start.

The only option that can be set is the listening port (via env var). This variable is only consulted on the first start when there is no DB. So even that can't be put into module.

There is an upstream issue (https://github.com/janeczku/calibre-web/issues/1856) with a proposal to add configuration file support. But before it gets implemented (if it gets implemented at all), there is basically no way to create a module.

If you really don't like the patch, I can drop it and settle with configuring `calibre-web` via UI.

> Is there an upstream commit with those changes we could fetch?

No.
