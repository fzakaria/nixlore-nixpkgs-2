From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpserver: init at 0.19.0
Date: Tue, 05 Mar 2024 20:19:36 +0000
Message-ID: <258998.rc1513453300@nixpkgs.nixlore.dev>
In-Reply-To: <258998.patch.fd0ad1ecca0b@nixpkgs.nixlore.dev>
References: <258998@nixpkgs.nixlore.dev> <258998.patch.fd0ad1ecca0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258998#discussion_r1513453300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhttpserver/package.nix b/pkgs/by-name/li/libhttpserver/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./bootstrap
> +    ./configure --prefix=$out --enable-same-directory-build
> +    runHook postConfigure
> +  '';

boostrap should be called in preConfigure and the flags should be moved to configureFlags and I think --prefix is already supplied
