From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efont-unicode: init at 0.4.2
Date: Sat, 12 Jun 2021 22:22:36 +0000
Message-ID: <126593.rc650442199@nixpkgs.nixlore.dev>
In-Reply-To: <126593.patch.c64e4d25f76d@nixpkgs.nixlore.dev>
References: <126593@nixpkgs.nixlore.dev> <126593.patch.c64e4d25f76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126593#discussion_r650442199
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/efont-unicode/default.nix b/pkgs/data/fonts/efont-unicode/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    for f in *.bdf; do
> +        faketime -f "1970-01-01 00:00:01" \
> +        fonttosfnt -v -m 2 -o "''${f%.bdf}.otb" "$f"
> +    done
> +  '';
> +
> +  installPhase = ''
> +    dir=share/fonts/misc

As suggested by the bot, you should add a `runHook runHook preInstall` and `runHook postInstall`. This is a best practice to allows end-users to easily extend the package phases. Similarly for buildPhase.
