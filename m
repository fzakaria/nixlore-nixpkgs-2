From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Mon, 24 Jan 2022 19:42:46 +0000
Message-ID: <156565.rc791094909@nixpkgs.nixlore.dev>
In-Reply-To: <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r791094909
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +                "Exec=$out/bin/electrum-grs %u" \
> +      --replace 'Exec=sh -c "PATH=\"\\$HOME/.local/bin:\\$PATH\"; electrum-grs --testnet %u"' \
> +                "Exec=$out/bin/electrum-grs --testnet %u"
> +
> +  '';
> +
> +  postFixup = lib.optionalString enableQt ''
> +    wrapQtApp $out/bin/electrum-grs

Do we need to manually run this? `wrapQtAppsHook` should automatically wrap everything in `$out/bin`, I think.
