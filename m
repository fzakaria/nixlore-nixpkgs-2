From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Fri, 27 May 2022 17:27:01 +0000
Message-ID: <173885.rc883807750@nixpkgs.nixlore.dev>
In-Reply-To: <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r883807750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +  '';
> +
> +  # Install only the interesting files
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 755 airgeddon.sh "$out/bin/airgeddon"
> +    install -dm 755 "$out/share/airgeddon"
> +    cp -dr --no-preserve='ownership' .airgeddonrc known_pins.db language_strings.sh plugins/ "$out/share/airgeddon/"

```suggestion
    cp -dr .airgeddonrc known_pins.db language_strings.sh plugins/ "$out/share/airgeddon/"
```
I am pretty sure nix should fix this on its own.
