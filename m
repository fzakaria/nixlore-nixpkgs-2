From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmid: init at 1.7.5
Date: Tue, 26 Oct 2021 21:51:36 +0000
Message-ID: <141659.rc736948788@nixpkgs.nixlore.dev>
In-Reply-To: <141659.rc736945215@nixpkgs.nixlore.dev>
References: <141659@nixpkgs.nixlore.dev> <141659.rc736945215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141659#discussion_r736948788
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/gmid/default.nix b/pkgs/servers/gemini/gmid/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ libressl libevent ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure PREFIX=$out
> +    runHook postConfigure
> +  '';

configureFlags will be appended, but there is no way to remove some default flag, in this case we should not pass `--prefix` flag, otherwise configure script will fail.
