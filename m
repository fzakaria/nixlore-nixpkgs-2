From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Wed, 13 Jan 2021 16:00:26 +0000
Message-ID: <109064.rc556638273@nixpkgs.nixlore.dev>
In-Reply-To: <109064.rc556122887@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.rc556122887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r556638273
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/default.nix b/pkgs/games/abuse/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchurl {
> +    url    = "http://abuse.zoy.org/raw-attachment/wiki/download/${pname}-${version}.tar.gz";
> +    sha256 = "0104db5fd2695c9518583783f7aaa7e5c0355e27c5a803840a05aef97f9d3488";
> +  };
> +
> +  configureFlags = [
> +    "--with-x"
> +    "--with-assetdir=$(out)/orig"

Why so? It happens to work without the parentheses, but I guess this is not something to rely on. This string will be interpolated into the Makefile, where the syntax to access environment variables is with the parentheses. (Without the parentheses, gcc is invoked with `-DASSETDIR="ut/orig"`.)
