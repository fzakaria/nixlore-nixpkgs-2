From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 15 Aug 2020 07:27:06 +0000
Message-ID: <94969.rc470949410@nixpkgs.nixlore.dev>
In-Reply-To: <94969.rc470945742@nixpkgs.nixlore.dev>
References: <94969@nixpkgs.nixlore.dev> <94969.rc470945742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94969#discussion_r470949410
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -10,37 +9,39 @@
> [...]
> 
> -  configureFlags =
> -    stdenv.lib.optionals linkStatic [ "--enable-static" "--disable-shared" ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  postInstall = ''
> +    moveToOutput bin $bin
> +    ln -s libbz2.so.1.0 libbz2.so.1

yea, likely it will
