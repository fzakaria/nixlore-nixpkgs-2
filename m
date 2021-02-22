From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 22 Feb 2021 17:26:07 +0000
Message-ID: <113994.rc580438198@nixpkgs.nixlore.dev>
In-Reply-To: <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r580438198
X-GitHub-Login: SuperSandro2000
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

I don't think packaging should add new options. Is there an upstream commit with those changes we could fetch?
