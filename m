From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Sun, 22 May 2022 15:12:53 +0000
Message-ID: <173885.rc878883587@nixpkgs.nixlore.dev>
In-Reply-To: <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r878883587
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    runHook preInstall
> +    install -Dm 755 airgeddon.sh "$out/bin/airgeddon"
> +    install -dm 755 "$out/share/airgeddon"
> +    cp -dr --no-preserve='ownership' .airgeddonrc known_pins.db language_strings.sh plugins/ "$out/share/airgeddon/"
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Hm I see now, u wanted to use the with lib for those two situations. This is not normally done but it is not wrong, so I guess it is fine.
