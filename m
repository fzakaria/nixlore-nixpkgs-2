From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: init at 1.7.65
Date: Mon, 08 Mar 2021 08:54:39 +0000
Message-ID: <115380.rc589258809@nixpkgs.nixlore.dev>
In-Reply-To: <115380.rc589206728@nixpkgs.nixlore.dev>
References: <115380@nixpkgs.nixlore.dev> <115380.rc589206728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115380#discussion_r589258809
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  makeFlags = [ "GIT_VERSION=\"v${version}\"" ] ++ lib.optional stdenv.isDarwin "NOLDLIBS=1";
> +
> +  buildInputs = [ readline openssl ];
> +
> +  installPhase = ''
> +    install -Dm755 -t $out/bin tpl

I prefer the former.
