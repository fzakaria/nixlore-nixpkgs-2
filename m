From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny, cinny-desktop: build from source
Date: Mon, 04 Sep 2023 18:40:10 +0000
Message-ID: <252835.rc1315158181@nixpkgs.nixlore.dev>
In-Reply-To: <252835.rc1315108026@nixpkgs.nixlore.dev>
References: <252835@nixpkgs.nixlore.dev> <252835.rc1315108026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252835#discussion_r1315158181
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -1,45 +1,74 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/cinnyapp/cinny-desktop/releases/download/v${version}/Cinny_desktop-x86_64.deb";
> -    sha256 = "sha256-Bh7qBlHh2bQ6y2HnI4TtxMU6N3t04tr1Juoul2KMrqs=";
> +  src = fetchFromGitHub {
> +    owner = "cinnyapp";
> +    repo = "cinny-desktop";
> +    rev = "v${version}";
> +    hash = "sha256-RYbK2oE60aQJx+Zarwc52T/RAqn33wsmRvdhaLdUscg=";

Good catch, I must've forgotten to update the hash after removing fetching submodules. FIxed now!
