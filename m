From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Feb 2021 11:42:32 +0000
Message-ID: <112477.rc575657439@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc574695184@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc574695184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r575657439
X-GitHub-Login: minijackson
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

I am no sure, as far as I know, nix-shell for a package has always worked for me, whether the package defines an `env`. But I am not proposing to remove them indefinitely, though. I think defining the shell there is nice, because we can easily extend it using all the attributes of the package.
