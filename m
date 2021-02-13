From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Feb 2021 03:47:32 +0000
Message-ID: <112477.rc575614870@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc574695184@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc574695184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r575614870
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,70 @@
> [...]
> +      dontInstall = true;
> +
> +      passthru = {
> +        packageName = name;
> +        env = shell self;
> +      };
> +    });
> +in pkg lib.fix

Isn't the passthru stuff used for potentially passing the shell ? I'm not sure, just wondering if by removing those, we are loosing the ability to define ourselves the shell so that the user doesn't need do
