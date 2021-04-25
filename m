From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: init at unstable-2021-04-25
Date: Sun, 25 Apr 2021 18:28:22 +0000
Message-ID: <120618.rc619856648@nixpkgs.nixlore.dev>
In-Reply-To: <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
References: <120618@nixpkgs.nixlore.dev> <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120618#discussion_r619856648
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/punes/default.nix b/pkgs/misc/emulators/punes/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    ./configure $configureFlags
> +
> +    runHook postConfigure
> +  '';

Done because the project uses mostly autoconf & only a single subproject uses cmake. Please suggest an appropriate `dontUseCmake = true`-esque option if there is one.
