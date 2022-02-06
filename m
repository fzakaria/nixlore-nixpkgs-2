From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sun, 06 Feb 2022 15:22:13 +0000
Message-ID: <157197.rc800194431@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc800193041@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc800193041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r800194431
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      HOME="home" dub add-local ncurses-${_d_ncurses_ver} ${_d_ncurses_ver}
> +      HOME="home" dub add-local containers-${_d_emsi_containers_ver} ${_d_emsi_containers_ver}
> +    '';
> +
> +    buildPhase = ''
> +      cd ${pname}-${version}
> +      HOME="../home" dub --skip-registry=all build -b release
> +    '';

So u suggest having the configurePhase being a preBuild phase?
