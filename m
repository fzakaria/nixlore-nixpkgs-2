From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: build from source
Date: Sat, 09 Jul 2022 15:53:04 +0000
Message-ID: <180798.rc917281680@nixpkgs.nixlore.dev>
In-Reply-To: <180798.rc917251162@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev> <180798.rc917251162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798#discussion_r917281680
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,48 +1,40 @@
> [...]
> -  });
> +  version = "0.47.5";
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  src = fetchFromGitHub {
> +    owner = "navidrome";
> +    repo = "navidrome";
> +    rev = "v${version}";

Changed the top-level attrSet to `rec` to pick up the correct version
