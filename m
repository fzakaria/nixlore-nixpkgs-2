From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: build from source
Date: Sat, 09 Jul 2022 15:55:50 +0000
Message-ID: <180798.rc917281901@nixpkgs.nixlore.dev>
In-Reply-To: <180798.rc917250736@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev> <180798.rc917250736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798#discussion_r917281901
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,48 +1,40 @@
> [...]
> +  version = "0.47.5";
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  src = fetchFromGitHub {
> +    owner = "navidrome";
> +    repo = "navidrome";
> +    rev = "v${version}";
> +    sha256 = "sha256-gTvJI+brdEpdpbEcdQycqw15seI+k5dMDVrjY3v6i14=";

Changed `sha256` to `hash`.

The nodejs part is not built at all! I didn't notice that there was a ui part that needed to get built. Changing PR to draft until that's done.
