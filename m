From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: init at 2.4.3
Date: Sat, 02 Jan 2021 09:22:14 +0000
Message-ID: <98665.rc550862619@nixpkgs.nixlore.dev>
In-Reply-To: <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
References: <98665@nixpkgs.nixlore.dev> <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98665#discussion_r550862619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    makeWrapper $out/games/wargus $out/bin/wargus \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ "$out" cdparanoia python ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Importer and scripts for Warcraft II: Tides of Darkness, the expansion Beyond the Dark Portal, and Aleonas Tales";
> +    homepage = "https://wargus.github.io/";
> +    license = licenses.gpl2;

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
