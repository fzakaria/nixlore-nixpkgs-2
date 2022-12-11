From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: init at 2.0.0
Date: Sun, 11 Dec 2022 18:00:57 +0000
Message-ID: <204807.rc1045273803@nixpkgs.nixlore.dev>
In-Reply-To: <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
References: <204807@nixpkgs.nixlore.dev> <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204807#discussion_r1045273803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      --replace 'Icon=/usr/share/icons/hicolor/512x512/apps/v2raya.png' 'Icon=v2raya'
> +
> +    wrapProgram $out/bin/v2rayA \
> +      --prefix PATH ":" "${lib.makeBinPath [ v2ray ]}" \
> +      --prefix XDG_DATA_DIRS ":" ${symlinkJoin {
> +        name = "assets";
> +        paths = [ v2ray-geoip v2ray-domain-list-community ];
> +      }}/share

Big inlines like this are not that readable, it should be done in a let in
