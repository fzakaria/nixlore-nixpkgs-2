From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Tue, 20 Jul 2021 19:33:05 +0000
Message-ID: <130824.rc673419383@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r673419383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    runHook preInstall
> +
> +    # Setup variables.
> +    local VENTOY_PATH="$out"/share/ventoy
> +    local ARCH=${if stdenv.is64bit then "x86_64"
> +                 else if stdenv.is32bit then "i386"
> +                 else if stdenv.isAarch64 then "aarch64"
> +                 else "mips64el"}

Don't default to mips64. If nothing matches it should throw.
