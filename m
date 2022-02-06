From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sun, 06 Feb 2022 20:37:17 +0000
Message-ID: <157197.rc800230043@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc800193041@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc800193041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r800230043
X-GitHub-Login: symphorien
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

the default buildPhase contains `runHook preBuild` and `runHook postBuild`. If you overwrite the default buildPhase (which is perfectly fine) you must call the hooks manually (even if you don't use them, so that you can do `btdu.overrideAttrs(o: {preBuild = "foo"; })`).
