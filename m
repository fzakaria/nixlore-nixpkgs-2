From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Tue, 13 Oct 2020 15:38:38 +0000
Message-ID: <98093.rc504055904@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.aa442d0660fb@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.aa442d0660fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r504055904
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  # for some reason, installPhase doesn't copy the compiled binary
> +  postInstall = ''
> +    cp ${portmod-rust}/lib/libportmod.so $(echo $out/lib/python*/*/portmod)/portmod.so
> +		for script in $out/bin/*
> +		do
> +		  wrapProgram $script \
> +        --prefix GIT_SSL_CAINFO : ${cacert}/etc/ssl/certs/ca-bundle.crt \

Switch tabs to spaces.
