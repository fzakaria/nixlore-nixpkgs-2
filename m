From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at unstable-2022-08-04
Date: Wed, 24 Aug 2022 18:31:14 +0000
Message-ID: <187900.rc954152923@nixpkgs.nixlore.dev>
In-Reply-To: <187900.rc954110779@nixpkgs.nixlore.dev>
References: <187900@nixpkgs.nixlore.dev> <187900.rc954110779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187900#discussion_r954152923
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedUserEnvPkgs = [ passBackend picker wtype wl-clipboard ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D tessen $out/bin/tessen
> +    install -Dm644 man/* -t $out/share/man/tessen
> +    install -Dm644 config $out/etc/xdg/tessen/config

The `config` file is supposed to be  `~/.config/tessen/config`, which the closest thing I've gotten to is `/etc/xdg/`
