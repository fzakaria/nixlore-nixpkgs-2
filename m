From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Mon, 26 Sep 2022 09:59:51 +0000
Message-ID: <192667.rc979811832@nixpkgs.nixlore.dev>
In-Reply-To: <192667.patch.7b4b779ead7e@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.patch.7b4b779ead7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r979811832
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>      install -m500 -D direnvrc $out/share/nix-direnv/direnvrc
> +
> +    # Allows NixOS to set DIRENV_CONFIG to /run/current-system/sw/share/direnv and have direnv load this

In that case, the module will also have to handle user settings since DIRENV_CONFIG is also used to locate the `direnv.toml`.

Alternatively, it could make sense to change direnv so it also loads all the libraries in 
`share/direnv/lib/*.sh`, following the XDG spec?
