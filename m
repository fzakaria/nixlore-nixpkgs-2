From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.musical-spectrum: init at unstable-2020-07-01
Date: Mon, 20 Jun 2022 11:27:56 +0000
Message-ID: <178292.rc901559283@nixpkgs.nixlore.dev>
In-Reply-To: <178292.patch.13ba5dda40aa@nixpkgs.nixlore.dev>
References: <178292@nixpkgs.nixlore.dev> <178292.patch.13ba5dda40aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178292#discussion_r901559283
X-GitHub-Login: jtojnar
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

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`. Though, in this case, it is better to rely on the default `installPhase`. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md> for more info.
