From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxfetch: init at unstable-2023-07-31
Date: Mon, 18 Mar 2024 00:43:22 +0000
Message-ID: <244297.rc1527660046@nixpkgs.nixlore.dev>
In-Reply-To: <244297.rc1527636819@nixpkgs.nixlore.dev>
References: <244297@nixpkgs.nixlore.dev> <244297.rc1527636819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244297#discussion_r1527660046
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maxfetch/package.nix b/pkgs/by-name/ma/maxfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "maxfetch";
> +    rev = "17baa4047073e20572403b70703c69696af6b68d";
> +    hash = "sha256-LzOhrFFjGs9GIDjk1lUFKhlnzJuEUrKjBcv1eT3kaY8=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 maxfetch $out/bin/maxfetch

I thought most of these programs would already be present on the end user's system, except curl maybe but that's only used in the update function which can't be used anyway.

I've wrapped gnused, ncurses (for tput) and procps (for ps). The only packages left out are curl, diffutils and gnupatch. These are only needed for updating.
