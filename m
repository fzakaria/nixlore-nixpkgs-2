From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybox: 2020-05-01 -> 2021-04-07
Date: Mon, 17 May 2021 10:10:22 +0000
Message-ID: <123013.rc633403973@nixpkgs.nixlore.dev>
In-Reply-To: <123013.rc633192578@nixpkgs.nixlore.dev>
References: <123013@nixpkgs.nixlore.dev> <123013.rc633192578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123013#discussion_r633403973
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/waybox/default.nix b/pkgs/applications/window-managers/waybox/default.nix
> @@ -16,13 +16,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "wizbright";
>      repo = pname;
> -    rev = "93811898f0eea3035145f593938d49d5af759b46";
> -    sha256 = "IOdKOqAQD87Rs3td8NVEgMnRF6kQSuQ64UVqeVqMBSM=";
> +    rev = "309ccd2faf08079e698104b19eff32b3a255b947";
> +    sha256 = "0kzss266jf1kgwnhk42vaakbmn269nphlq9xjsapp6mhccd9qz8v";

Sure. Feel free to apply such "cosmetic" changes via the GH UI and use squash and merge (or manually via Git) ;)

But may I ask what your reasons for that are? `nix-prefetch-url` still uses the old format (at least with stable Nix - that's also the reason why I'll default to them for now, except when I use nix-update or other tools - see also https://nixos.org/manual/nixpkgs/unstable/#sec-source-hashes) and AFAIK `sha256 = "sha256-...` is still preferable for `nix-update` as that cannot handle `hash = ...` yet (but maybe that has already changed). So yes, we're moving towards SRI and there's nothing wrong with that but AFAIK the old hashes are still perfectly fine (or am I missing something?).
