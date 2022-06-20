From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.musical-spectrum: init at unstable-2020-07-01
Date: Mon, 20 Jun 2022 13:18:37 +0000
Message-ID: <178292.rc901653432@nixpkgs.nixlore.dev>
In-Reply-To: <178292.rc901559283@nixpkgs.nixlore.dev>
References: <178292@nixpkgs.nixlore.dev> <178292.rc901559283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178292#discussion_r901653432
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "Musical spectrum plugin for the DeaDBeeF music player";
> +    homepage = "https://github.com/cboxdoerfer/ddb_musical_spectrum";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.ddelabru ];
> +  };
> +
> +  installPhase = ''

I added calls to the `preInstall` and `postInstall` hooks. Using the default `installPhase` doesn't work for this plugin without some additional changes, because the plugin's Makefile doesn't have an install target; instead a script is supplied that would need to be modified for the purposes of this derivation.
