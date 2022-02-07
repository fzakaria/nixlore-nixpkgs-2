From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: init at 25.5.1
Date: Mon, 07 Feb 2022 11:05:19 +0000
Message-ID: <157921.rc800544616@nixpkgs.nixlore.dev>
In-Reply-To: <157921.rc800251514@nixpkgs.nixlore.dev>
References: <157921@nixpkgs.nixlore.dev> <157921.rc800251514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157921#discussion_r800544616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch-setup/default.nix b/pkgs/games/itch-setup/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-bcJKqhgZK42Irx12BIvbTDMb/DHEOEXljetlDokF7x8=";
> +    executable = true;
> +  };
> +
> +in
> +(writeShellScriptBin pname ''exec ${steam-run}/bin/steam-run ${src} "$@"'') // {
> +
> +  passthru = { inherit pname version src; };

oh, yeah only for mkDerivation, not for writeShellScriptBin.
