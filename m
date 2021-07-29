From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 16:16:49 +0000
Message-ID: <131864.rc679298803@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923616@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r679298803
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    EOF
> +
> +    chmod +x $out/bin/launch-rott
> +
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [ desktopItem ];

I'm not sure if this is always a good general rule of thumb. I can also imagine that for certain packages, there's more additional configuration required, such as generating configuration files and sub packages.

In such cases it's IMO more readable to define these "sub parts" in a let block. Then as a reader you can see that there's a package that itself consists of other parts, without being overwhelmed with the implementation of these sub parts.

Anyway, this kind of practice is obviously a matter of taste.

Since this package only refers to one desktop configuration file, I don't really mind changing it -- the construction of a single configuration file nested inside a derivation should still be readable.
