From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Thu, 22 Jul 2021 20:48:13 +0000
Message-ID: <130824.rc675151918@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r675151918
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    # Setup variables.
> +    local VENTOY_PATH="$out"/share/ventoy
> +    local ARCH=${if stdenv.is64bit then "x86_64"
> +                 else if stdenv.is32bit then "i386"
> +                 else if stdenv.isAarch64 then "aarch64"
> +                 else if stdenv.isMips then "mips64el"
> +                 else ""}
> +    [ -z "$ARCH" ] && exit 1

I think an evaluation error should be thrown if the arch isn't supported. Is that already true by setting `platforms = platforms.linux` in meta?
