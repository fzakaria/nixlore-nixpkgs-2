From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: init at 1.7.65
Date: Mon, 08 Mar 2021 08:23:10 +0000
Message-ID: <115380.rc589241390@nixpkgs.nixlore.dev>
In-Reply-To: <115380.rc589206662@nixpkgs.nixlore.dev>
References: <115380@nixpkgs.nixlore.dev> <115380.rc589206662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115380#discussion_r589241390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace '-I/usr/local/include' "" \
> +      --replace '-I/usr/local/lib' ""
> +  '';
> +
> +  makeFlags = [ "GIT_VERSION=\"v${version}\"" ] ++ lib.optional stdenv.isDarwin "NOLDLIBS=1";

The line in https://github.com/infradig/trealla/blob/v1.7.35/Makefile#L1 sould be ?= IIRC. Good catch.
