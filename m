From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 31 Oct 2022 18:36:31 +0000
Message-ID: <133537.rc1009742149@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc996711782@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc996711782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1009742149
X-GitHub-Login: Yarny0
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

Yes, that's the idea of this line.  I expanded the line to print an error message.
