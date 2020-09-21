From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: support --force-device-scale-factor for high-DPI displays
Date: Mon, 21 Sep 2020 17:23:16 +0000
Message-ID: <98350.rc492225296@nixpkgs.nixlore.dev>
In-Reply-To: <98350.patch.4f03644c56dd@nixpkgs.nixlore.dev>
References: <98350@nixpkgs.nixlore.dev> <98350.patch.4f03644c56dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98350#discussion_r492225296
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/wrapper.nix b/pkgs/applications/audio/spotify/wrapper.nix
> @@ -0,0 +1,32 @@
> [...]
> +  paths = [ spotify-unwrapped.out ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  preferLocalBuild = true;
> +  passthru.unwrapped = spotify-unwrapped;
> +  postBuild = ''
> +    rm $out/bin/spotify
> +    makeWrapper ${spotify-unwrapped}/share/spotify/spotify $out/bin/spotify \

`wrapProgram $out/bin/spotify --add-flags ...` should be sufficient.
