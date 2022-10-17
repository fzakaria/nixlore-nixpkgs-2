From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 17 Oct 2022 07:43:49 +0000
Message-ID: <133537.rc996711782@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r996711782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db/default.nix b/pkgs/misc/cups/drivers/foomatic-db/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  # have to unzip them later in order to patch them
> +  configureFlags = [ "--disable-gzip-ppds" ];
> +
> +  # make ppd files available to cups,
> +  # use a package-specific subdirectory to avoid
> +  # conflicts with other ppd-containing packages
> +  postInstall = ''
> +    [[ -d "${placeholder "out"}/share/foomatic/db/source/PPD" ]]

Is this line meant to make the nix builder exit if this directory doesn't exist? If so, perhaps an `if` statement with a nicer exit message will be better.
